From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justbuild: Fix build
Date: Tue, 09 Apr 2024 19:16:30 +0000
Message-ID: <302892.rc1558168192@nixpkgs.nixlore.dev>
In-Reply-To: <302892.patch.5c0117766630@nixpkgs.nixlore.dev>
References: <302892@nixpkgs.nixlore.dev> <302892.patch.5c0117766630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302892#discussion_r1558168192
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/justbuild/package.nix b/pkgs/by-name/ju/justbuild/package.nix
> @@ -170,7 +172,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = with lib; {
> -    broken = true; # last successful build 2024-01-26
> +    broken = stdenv.isDarwin;

```suggestion
    platforms = platforms.linux;
```
