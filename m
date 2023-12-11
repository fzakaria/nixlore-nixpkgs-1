From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-typify: init at 0.0.14
Date: Mon, 11 Dec 2023 11:31:45 +0000
Message-ID: <273252.rc1422336634@nixpkgs.nixlore.dev>
In-Reply-To: <273252.patch.2562649f2b5d@nixpkgs.nixlore.dev>
References: <273252@nixpkgs.nixlore.dev> <273252.patch.2562649f2b5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273252#discussion_r1422336634
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-typify/package.nix b/pkgs/by-name/ca/cargo-typify/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  cargoBuildFlags = [ "-p" "${pname}" ];
> +
> +  nativeCheckInputs = [ rustfmt ];
> +
> +  preCheck = ''
> +    # cargo-typify depends on rustfmt-wrapper, which requires RUSTFMT:
> +    export RUSTFMT="${rustfmt}/bin/rustfmt"

```suggestion
    export RUSTFMT="${lib.getExe rustfmt}"
```
