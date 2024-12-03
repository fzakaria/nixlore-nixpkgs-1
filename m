From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] nixos-rebuild-ng: implement the remaining missing features
Date: Tue, 03 Dec 2024 12:09:43 +0000
Message-ID: <360215.c2514388669@nixpkgs.nixlore.dev>
In-Reply-To: <360215@nixpkgs.nixlore.dev>
References: <360215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360215#issuecomment-2514388669
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada I noticed that currently when doing `build` or `test` the profile gets registered, which I don't think is correct. Especially for `build`.

Below patch fixes this:
```patch
commit ced49e2a09dbf12621df21b25af72bc2d07fe6aa
Author: r-vdp <ramses@well-founded.dev>
Date:   Tue Dec 3 13:05:06 2024 +0100

    nixos-rebuild-ng: don't try to register the profile when doing build or test

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index 043aa9a3e157..270014f04952 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -322,6 +322,7 @@ def execute(argv: list[str]) -> None:
                     from_host=build_host,
                     **copy_flags,
                 )
+            if action in (Action.SWITCH, Action.BOOT):
                 nix.set_profile(
                     profile,
                     path_to_config,

```
