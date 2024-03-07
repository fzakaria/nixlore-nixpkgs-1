From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor flashprog
Date: Thu, 07 Mar 2024 10:48:30 +0000
Message-ID: <291897.rc1515949430@nixpkgs.nixlore.dev>
In-Reply-To: <291897.rc1513464500@nixpkgs.nixlore.dev>
References: <291897@nixpkgs.nixlore.dev> <291897.rc1513464500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291897#discussion_r1515949430
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
> @@ -24,19 +26,29 @@ stdenv.mkDerivation rec {
> [...]
> -    libjaylink
>      libusb1
>    ] ++ lib.optionals (!stdenv.isDarwin) [
> -    libgpiod_1
>      pciutils
> +  ] ++ lib.optionals with_jlink [
> +    libjaylink
> +  ] ++ lib.optionals (stdenv.isLinux && with_gpio) [

This is not the typical code on Nixpkgs.
We usually employ

```nix
{
... 
, enableXYZ? systemHasABC
... 
}:

{
... 
  confstring = if enableXYZ then "--enable-xyz" else "disable-xyz";
... 
} 
```

in such cases.
The other format

```nix
{
... 
, enableXYZ? true
... 
}:

{
... 
  confstring = if (enableXYZ && systemHasABC) then "--enable-xyz" else "disable-xyz";
... 
} 
```

makes `enableXYZ` a no-op when `systemHasABC` is false, violating the intention of the user that sets `enableXYZ`.

Look at Emacs as an example.

If it is so essential and imperative to build with `enableXYZ` only when `systemHasABC` is true, then use an assertion:

```nix
{
... 
, enableXYZ? systemHasABC
... 
}:

assert enableXYZ - > systemHasABC;
{
... 
  confstring = if enableXYZ then "--enable-xyz" else "disable-xyz";
... 
} 
```
