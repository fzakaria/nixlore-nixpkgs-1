From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yt-dlp: move to by-name, add curl impersonation support
Date: Mon, 22 Jul 2024 13:01:56 +0000
Message-ID: <329015.rc1686516261@nixpkgs.nixlore.dev>
In-Reply-To: <329015.rc1686458793@nixpkgs.nixlore.dev>
References: <329015@nixpkgs.nixlore.dev> <329015.rc1686458793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329015#discussion_r1686516261
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
> @@ -32,6 +32,7 @@ python3Packages.buildPythonApplication rec {
>    dependencies = with python3Packages; [
>      brotli
>      certifi
> +    curl-cffi

cffi is already brought in by `requests` -> `brotlicffi` as well as `cryptography`, so:
```
$ nvd diff $(nix build nixpkgs#yt-dlp --print-out-paths --no-link) $(nix build .#yt-dlp --print-out-paths --no-link) 
<<< /nix/store/m47znwi2bc09g66j2kn6k7fvfx9cvr38-python3.12-yt-dlp-2024.7.16
>>> /nix/store/15yyji6jvb00ag79sviw756jiqhjrhck-yt-dlp-2024.7.16
Added packages:
[A.]  #1  curl-impersonate-chrome  0.6.1
[A+]  #2  python3.12-curl-cffi     0.7.0b4
[A+]  #3  yt-dlp                   2024.7.16
Removed packages:
[R-]  #1  python3.12-yt-dlp  2024.7.16
Closure size: 94 -> 96 (3 paths added, 1 paths removed, delta +2, disk usage +5.5MiB).
```
```
$ nix store diff-closures nixpkgs#yt-dlp .#yt-dlp
curl-impersonate-chrome: ∅ → 0.6.1, +5070.7 KiB
python3.12-curl-cffi: ∅ → 0.7.0b4, +568.4 KiB
python3.12-yt-dlp: 2024.7.16 → ∅, -31248.1 KiB
yt-dlp: ∅ → 2024.7.16, +31225.2 KiB
```
