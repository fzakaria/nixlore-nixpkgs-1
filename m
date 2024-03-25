From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Xorriso updates
Date: Mon, 25 Mar 2024 00:34:54 +0000
Message-ID: <298162.rc1536951031@nixpkgs.nixlore.dev>
In-Reply-To: <298162.patch.5c1cc75ad3b2@nixpkgs.nixlore.dev>
References: <298162@nixpkgs.nixlore.dev> <298162.patch.5c1cc75ad3b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298162#discussion_r1536951031
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libisoburn/package.nix b/pkgs/by-name/li/libisoburn/package.nix
> @@ -28,10 +32,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      libburn
>      libisofs
> +  ] ++ lib.optionals stdenv.isLinux [
> +    acl
> +    attr
>    ];
>  
>    propagatedBuildInputs = [

```suggestion
  propagatedBuildInputs = lib.optionals stdenv.isLinux [
```
