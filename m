From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Detangle Python `krb5` dependency mess
Date: Thu, 08 Aug 2024 14:59:07 +0000
Message-ID: <333058.rc1709701049@nixpkgs.nixlore.dev>
In-Reply-To: <333058.rc1709681506@nixpkgs.nixlore.dev>
References: <333058@nixpkgs.nixlore.dev> <333058.rc1709681506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333058#discussion_r1709701049
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6511,9 +6511,7 @@ self: super: with self; {
>  
>    k-diffusion = callPackage ../development/python-modules/k-diffusion { };
>  
> -  k5test = callPackage ../development/python-modules/k5test {
> -    inherit (pkgs) krb5 findutils;

I thought of doing it this way, but it seems far too easy to mistake system `krb5` from the PyPI one when reading the package derivation. I could, however, add a comment to the input list explaining this nuance.
