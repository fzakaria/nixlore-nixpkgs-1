From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: fix syntax error causing patches to not be applied
Date: Tue, 06 May 2025 18:29:44 +0000
Message-ID: <404700.rc2076040514@nixpkgs.nixlore.dev>
In-Reply-To: <404700.patch.9a35e8861312@nixpkgs.nixlore.dev>
References: <404700@nixpkgs.nixlore.dev> <404700.patch.9a35e8861312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404700#discussion_r2076040514
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/librewolf/librewolf.nix b/pkgs/applications/networking/browsers/librewolf/librewolf.nix
> @@ -15,7 +15,7 @@ rec {
>  
>    extraPostPatch = ''
>      while read patch_name; do
> -      if [ "$patch_name" -neq "patches/macos-import-vector.patch"]; then
> +      if [ "$patch_name" -neq "patches/macos-import-vector.patch" ]; then

```suggestion
      if [ "$patch_name" != "patches/macos-import-vector.patch" ]; then
```
