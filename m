From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sword: 1.8.1 -> 1.9.0
Date: Fri, 17 May 2024 02:00:41 +0000
Message-ID: <312310.rc1604250763@nixpkgs.nixlore.dev>
In-Reply-To: <312310.patch.f4dc8f8e7994@nixpkgs.nixlore.dev>
References: <312310@nixpkgs.nixlore.dev> <312310.patch.f4dc8f8e7994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312310#discussion_r1604250763
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sword/package.nix b/pkgs/by-name/sw/sword/package.nix
> @@ -1,32 +1,53 @@
> [...]
>    prePatch = ''
>      patchShebangs .;
>    '';
>  
> -  configureFlags = [ "--without-conf" "--enable-tests=no" ];
> +  configureFlags = [
> +    "--without-conf"
> +    "--enable-tests=no"

```suggestion
    (lib.withFeature true "conf")
    (lib.enableFeature false "tests")
```
