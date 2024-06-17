From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwtch-ui: init at 1.15.0
Date: Mon, 17 Jun 2024 21:25:42 +0000
Message-ID: <320396.rc1643448090@nixpkgs.nixlore.dev>
In-Reply-To: <320396@nixpkgs.nixlore.dev>
References: <320396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320396#discussion_r1643448090
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29698,6 +29698,10 @@ with pkgs;
>  
>    cutecapture = callPackage ../applications/video/cutecapture { };
>  
> +  cwtch-ui = callPackage ../by-name/cw/cwtch-ui/package.nix {
> +    flutter = flutter313;

I feel a bit iffy about calling flutter319 here. flutter319 should also be available in by-name packages. 
In other packages I see patter like this to pin version.
https://github.com/NixOS/nixpkgs/blob/5bbede523a48ac140ee25ea6e203f86d79f415b6/pkgs/by-name/bi/bitwarden-desktop/package.nix#L29

```
{ flutter313, ...}: let
   flutter = flutter313;
in
```
