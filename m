From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysaml2: 7.5.0 -> 7.5.2
Date: Fri, 04 Apr 2025 09:11:56 +0000
Message-ID: <381222.rc2028424317@nixpkgs.nixlore.dev>
In-Reply-To: <381222.patch.768d5fa4e31c@nixpkgs.nixlore.dev>
References: <381222@nixpkgs.nixlore.dev> <381222.patch.768d5fa4e31c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381222#discussion_r2028424317
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysaml2/default.nix b/pkgs/development/python-modules/pysaml2/default.nix
> @@ -34,13 +35,17 @@ buildPythonPackage rec {
> [...]
> +    hash = "sha256-2mvAXTruZqoSBUgfT2VEAnWQXVdviG0e49y7LPK5x00=";
>    };
>  
>    patches = [
>      (replaceVars ./hardcode-xmlsec1-path.patch {
>        inherit xmlsec;
>      })
> +    (fetchpatch {

```suggestion
    # Why is this patch needed? What does it do?
    (fetchpatch {
      name = "<PATH_NAME>";
```
