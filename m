From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet/update.sh: fix error when output path contains spaces
Date: Sun, 22 Dec 2024 18:37:14 +0000
Message-ID: <367425.rc1895020563@nixpkgs.nixlore.dev>
In-Reply-To: <367425.patch.9ddace0b092f@nixpkgs.nixlore.dev>
References: <367425@nixpkgs.nixlore.dev> <367425.patch.9ddace0b092f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367425#discussion_r1895020563
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
> @@ -283,7 +283,7 @@ update() {
>      if [ "$patch_specified" == false ] && [ -f "$output" ]; then
>          local -a versions
>          IFS= readarray -d '' versions < <(
> -            nix-instantiate --eval --json -E "with (import $output {
> +            nix-instantiate --eval --json -E "with (import \"$output\" {

This is a bit hacky.  I'm not sure if there's a good way to escape a nix string from bash.
