From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minio: harden service
Date: Wed, 16 Jul 2025 02:11:33 +0000
Message-ID: <377887.c3076483783@nixpkgs.nixlore.dev>
In-Reply-To: <377887@nixpkgs.nixlore.dev>
References: <377887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377887#issuecomment-3076483783
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bachp yes I tested a custom `dataDir` and `configDir`, with both the NixOS test, and on my local setup.  I didn't use [`ProtectSystem`](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#ProtectSystem=) in the hardening for this reason.

Here's the NixOS test modification if you want to try it yourself.

```patch
diff --git a/nixos/tests/minio.nix b/nixos/tests/minio.nix
index bf3a74e6330d..30a90e1cb046 100644
--- a/nixos/tests/minio.nix
+++ b/nixos/tests/minio.nix
@@ -61,6 +61,8 @@ in
         services.minio = {
           enable = true;
           inherit rootCredentialsFile;
+          dataDir = ["/mydata"];
+          configDir = "/myconfig";
         };
         environment.systemPackages = [ pkgs.minio-client ];
```
