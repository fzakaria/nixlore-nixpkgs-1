From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcat: correctly set mainProgram
Date: Fri, 19 Jan 2024 02:37:28 +0000
Message-ID: <281464.rc1458214773@nixpkgs.nixlore.dev>
In-Reply-To: <281464.patch.25da35c76356@nixpkgs.nixlore.dev>
References: <281464@nixpkgs.nixlore.dev> <281464.patch.25da35c76356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281464#discussion_r1458214773
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11137,7 +11137,11 @@ with pkgs;
>  
>    netbox2netshot = callPackage ../tools/admin/netbox2netshot { };
>  
> -  netcat = libressl.nc;
> +  netcat = libressl.nc.overrideAttrs (old: {
> +    meta = old.meta // {
> +      mainProgram = "netcat";

binary in the output is `nc` instead of `netcat`.

```suggestion
      mainProgram = "nc";
```
