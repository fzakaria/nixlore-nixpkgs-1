From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swayfx-unwrapped: backport fix to support updated libinput
Date: Thu, 23 Jan 2025 18:52:15 +0000
Message-ID: <376189.rc1927526794@nixpkgs.nixlore.dev>
In-Reply-To: <376189.patch.7933373dd9ff@nixpkgs.nixlore.dev>
References: <376189@nixpkgs.nixlore.dev> <376189.patch.7933373dd9ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376189#discussion_r1927526794
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swayfx-unwrapped/package.nix b/pkgs/by-name/sw/swayfx-unwrapped/package.nix
> @@ -57,6 +58,12 @@ stdenv.mkDerivation (finalAttrs: {
>      [
>        ./load-configuration-from-etc.patch
>  
> +      (fetchpatch2 {
> +        # fix missing switch statement for newer libinput
> +        url = "https://github.com/swaywm/sway/pull/8470.patch";

```suggestion
        url = "https://github.com/swaywm/sway/pull/8470.patch?full_index=1";
```

(and hash will have to be updated, naturally)
