From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS Integration tests: Re-enable for macOS
Date: Sun, 23 Feb 2025 10:21:43 +0000
Message-ID: <303597.c2676758431@nixpkgs.nixlore.dev>
In-Reply-To: <303597@nixpkgs.nixlore.dev>
References: <303597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303597#issuecomment-2676758431
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK.  As this keeps delaying nixpkgs channels all the time, I threw an hour at it or so, but I only managed to remove a part of these jobs by:
```diff
--- a/nixos/lib/testing/default.nix
+++ b/nixos/lib/testing/default.nix
@@ -11,2 +11,4 @@ let
     module:
+    # Infra issue: virtualization on darwin doesn't seem to work yet.
+    lib.addMetaAttrs { hydraPlatforms = lib.platforms.linux; }
     (evalTest (
```

Some other jobs remained, e.g. quick test:
```bash
nix eval -f pkgs/top-level/release.nix tests.devShellTools.nixos.x86_64-darwin.name
```
