From: "siddarthkay" <siddarthkay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcbeautify: init at 1.4.0
Date: Tue, 06 Feb 2024 13:14:53 +0000
Message-ID: <286284.rc1479766754@nixpkgs.nixlore.dev>
In-Reply-To: <286284.rc1479756063@nixpkgs.nixlore.dev>
References: <286284@nixpkgs.nixlore.dev> <286284.rc1479756063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286284#discussion_r1479766754
X-GitHub-Login: siddarthkay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20309,6 +20309,8 @@ with pkgs;
>  
>    xcpretty = callPackage ../development/tools/xcpretty { };
>  
> +  xcbeautify = callPackage ../by-name/xc/xcbeautify/package.nix { stdenv = gcc13Stdenv; };
> +

yeah I only did that otherwise the build on this PR would complain with : 

```
pkgs.xcbeautify: This is a new top-level package of the form `callPackage 
./pkgs/development/tools/xcbeautify { }`. Please define it in 
pkgs/by-name/xc/xcbeautify/package.nix instead. See `pkgs/by-name/README.md` for 
more details. Since the second `callPackage` argument is `{ }`, no manual `callPackage` 
(e.g. in `pkgs/top-level/all-packages.nix`) is needed anymore.
```
