From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcp: fix build on darwin
Date: Thu, 19 Jun 2025 12:32:16 +0000
Message-ID: <418144.rc2156908633@nixpkgs.nixlore.dev>
In-Reply-To: <418144.patch.257439de746a@nixpkgs.nixlore.dev>
References: <418144@nixpkgs.nixlore.dev> <418144.patch.257439de746a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418144#discussion_r2156908633
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcp/package.nix b/pkgs/by-name/xc/xcp/package.nix
> @@ -32,6 +33,28 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      "test_no_xattr"
>      "test_no_perms"
>    ];
> +  checkFlags = lib.optionals (stdenv.isDarwin) [

```suggestion
  checkFlags = lib.optionals stdenv.isDarwin [
```
