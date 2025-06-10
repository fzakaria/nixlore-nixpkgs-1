From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: technitium-dns-server: libmsquic not recognised
Date: Tue, 10 Jun 2025 12:07:02 +0000
Message-ID: <397623.c2958951144@nixpkgs.nixlore.dev>
In-Reply-To: <397623@nixpkgs.nixlore.dev>
References: <397623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397623#issuecomment-2958951144
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce this by:

- cherry pick https://github.com/NixOS/nixpkgs/pull/383225 to fix the test
- open admin port on host during test:

```
diff --git a/nixos/tests/technitium-dns-server.nix b/nixos/tests/technitium-dns-server.nix
index 7ac06371ead9..8d95f35a9bfe 100644
--- a/nixos/tests/technitium-dns-server.nix
+++ b/nixos/tests/technitium-dns-server.nix
@@ -10,6 +10,9 @@
           enable = true;
           openFirewall = true;
         };
+        virtualisation.forwardPorts = [
+          { from = "host"; host.port = 5380; guest.port = 5380; }
+        ];
       };
   };
``` 

- start test `nix run -f. nixosTests.technitium-dns-server.driverInteractive` then `start_all()`
- go to admin on localhost:5380
- run a query in 'dns client' using QUIC

This should fix it: #415555.

It gets rid of the error message, but I didn't actually get a valid response since I was running in an isolated test VM.  I'd appreciate it if someone could verify that it actually works.
