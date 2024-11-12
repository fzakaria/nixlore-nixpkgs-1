From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devmode: make reusable
Date: Tue, 12 Nov 2024 08:27:13 +0000
Message-ID: <354556.rc1837668608@nixpkgs.nixlore.dev>
In-Reply-To: <354556.patch.0ca0659136fe@nixpkgs.nixlore.dev>
References: <354556@nixpkgs.nixlore.dev> <354556.patch.0ca0659136fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354556#discussion_r1837668608
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/doc-support/package.nix b/doc/doc-support/package.nix
> @@ -95,10 +97,14 @@ stdenvNoCC.mkDerivation (
> [...]
> +      shell =
> +        let
> +          devmode' = devmode.override {
> +            buildArgs = "./.";
> +            open = "/share/doc/nixpkgs/manual.html";
> +          };
> +        in
> +        mkShellNoCC { packages = [ devmode' ]; };

Good to learn of `mkShellNoCC`
