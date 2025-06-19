From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve
Date: Thu, 19 Jun 2025 01:30:28 +0000
Message-ID: <386401.c2986242182@nixpkgs.nixlore.dev>
In-Reply-To: <386401@nixpkgs.nixlore.dev>
References: <386401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386401#issuecomment-2986242182
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the same problem.

 `nix-info -m`
- system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.11 (Xantusia), 25.11.20250617.9e83b64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/ny8c07vsrfwcb1c4i3jcpbi3qi4w9wy6-source`

Tried with `NIXPKGS_ALLOW_UNFREE=1 nix run nixpkgs#davinci-resolve --impure`. The dependency chain seems to be `appimage-run-fhsenv-rootfs` -> `libsecret` -> `gjs` (`nativeCheckInputs` of all places) -> `spidermonkey_128`. But [`spidermonkey_128` builds just fine](https://hydra.nixos.org/build/300520793)... well it seems like it wants to build it for `i686-linux`, is this _really_ needed?

To me, the `davinci-resolve` build should go like this:
- Everything gets fetched from `cache.nixos.org` _except_ the resolve appimage
- Appimage gets downloaded and extracted
- FHS env gets built
- Profit, only took a couple of minutes

Even on your commit (`NIXPKGS_ALLOW_UNFREE=1 nix run github:NixOS/nixpkgs/303bd8071377433a2d8f76e684ec773d70c5b642#davinci-resolve --impure`) I get to rebuild spidermonkey et al (there's even more to rebuild in that case)...

I've been able to sidestep this with the following patch to `master`:
```patch
diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 2faf818d24..ed6511e2a2 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -243,7 +243,7 @@
         pciutils # for FreeCAD
         pipewire # immersed-vr wayland support
 
-        libsecret # For bitwarden
+        (libsecret.overrideAttrs { doCheck = false; nativeCheckInputs = []; }) # For bitwarden
         libmpg123 # Slippi launcher
         brotli # TwitchDropsMiner
       ];

```
But I'm not sure if this is the way. cc @alexyao2015 for adding `libsecret` to `multiPkgs` (https://github.com/NixOS/nixpkgs/pull/343845). I wonder if `libsecret` needs to be also compiled for i686 here in order for bitwarden to work. AFAICT I could use bitwarden just fine (create account, login, save password to vault) after removing `libsecret` from `appimage-run` (appimage from [bitwarden.com](https://bitwarden.com/download/?app=desktop&platform=linux&variant=appimage)). In any case, reopening...
