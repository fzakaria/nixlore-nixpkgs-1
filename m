From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] roc: init at alpha3
Date: Wed, 05 Mar 2025 16:55:15 +0000
Message-ID: <387308.rc1981811864@nixpkgs.nixlore.dev>
In-Reply-To: <387308.patch.f0dc3caaa43a@nixpkgs.nixlore.dev>
References: <387308@nixpkgs.nixlore.dev> <387308.patch.f0dc3caaa43a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387308#discussion_r1981811864
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roc/package.nix b/pkgs/by-name/ro/roc/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "roc";
> +  version = "alpha3";
> +
> +  src = fetchFromGitHub {
> +    owner = "roc-lang";
> +    repo = pname;

```suggestion
    repo = "roc";
```
Avoid interpolating `pname`. Ideally, the `pname` can be changed without altering the output of the derivation.
