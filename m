From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlrc: init at 1.7.1
Date: Tue, 14 Nov 2023 15:13:21 +0000
Message-ID: <265908.rc1392759283@nixpkgs.nixlore.dev>
In-Reply-To: <265908.patch.882f864a0ab5@nixpkgs.nixlore.dev>
References: <265908@nixpkgs.nixlore.dev> <265908.patch.882f864a0ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265908#discussion_r1392759283
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlrc/package.nix b/pkgs/by-name/tl/tlrc/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "tlrc";
> +  version = "1.7.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "tldr-pages";
> +    repo = pname;

```suggestion
    repo = "tlrc";
```

Seems to be required to not use `pname` here. Not sure why but I got told so on previous PRs
