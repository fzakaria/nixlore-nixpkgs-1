From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] construct: init at 0.1.0
Date: Sat, 17 Feb 2024 05:31:17 +0000
Message-ID: <289114.rc1493225330@nixpkgs.nixlore.dev>
In-Reply-To: <289114.patch.891957097744@nixpkgs.nixlore.dev>
References: <289114@nixpkgs.nixlore.dev> <289114.patch.891957097744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289114#discussion_r1493225330
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/construct/package.nix b/pkgs/by-name/co/construct/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "construct";
> +  version = "master";
> +
> +  src = fetchFromGitHub {
> +    owner = "Thomas-de-Bock";
> +    repo = "${finalAttrs.pname}";

It seems the nixpkgs considers use of `pname` in `src` an "anti-pattern" (see #277994 and #278611 for details):

```suggestion
    repo = "construct";
```
