From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] construct: init at 0.1.0
Date: Mon, 19 Feb 2024 16:36:42 +0000
Message-ID: <289114.rc1494819989@nixpkgs.nixlore.dev>
In-Reply-To: <289114.patch.891957097744@nixpkgs.nixlore.dev>
References: <289114@nixpkgs.nixlore.dev> <289114.patch.891957097744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289114#discussion_r1494819989
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/construct/package.nix b/pkgs/by-name/co/construct/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "construct";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Thomas-de-Bock";
> +    repo = "construct";
> +    rev = "${finalAttrs.version}";

Given that `version` is already a string and since the upstream release is already `0.1.0`, as opposed to some repos tagging with `v` as a prefix, e.g. `v0.1.0` the following should work too:

```suggestion
    rev = finalAttrs.version;
```
