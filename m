From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox, thunderbird: enable wrapped derivations for darwin
Date: Sun, 16 Feb 2025 20:13:50 +0000
Message-ID: <377863.rc1957404832@nixpkgs.nixlore.dev>
In-Reply-To: <377863.patch.b856437376fd@nixpkgs.nixlore.dev>
References: <377863@nixpkgs.nixlore.dev> <377863.patch.b856437376fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377863#discussion_r1957404832
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13448,23 +13446,23 @@ with pkgs;
> [...]
>  
>    firefox-beta-bin = res.wrapFirefox firefox-beta-bin-unwrapped {
>      pname = "firefox-beta-bin";
> -    desktopName = "Firefox Beta";
>    };
>  
>    firefox-devedition-bin-unwrapped = callPackage ../applications/networking/browsers/firefox-bin {
> +    applicationName = firefox-devedition-unwrapped.passthru.applicationName;

```suggestion
    inherit (firefox-devedition-unwrapped.passthru) applicationName;
```
same can be done to multiple ocures above
