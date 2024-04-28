From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mathemagix: add configure parameters
Date: Sun, 28 Apr 2024 22:59:53 +0000
Message-ID: <307556.rc1582430505@nixpkgs.nixlore.dev>
In-Reply-To: <307556.patch.cfb7448bf3bb@nixpkgs.nixlore.dev>
References: <307556@nixpkgs.nixlore.dev> <307556.patch.cfb7448bf3bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307556#discussion_r1582430505
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mathemagix/package.nix b/pkgs/by-name/ma/mathemagix/package.nix
> @@ -22,6 +34,32 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    strictDeps = true;
>  
> +  configureFlags = lib.optionals enable-algebramix [
> +    "--enable-algebramix"

```suggestion
  configureFlags = [
    (lib.enableFeature enableAlgebramix "algebramix")
```

and repeat the pattern
