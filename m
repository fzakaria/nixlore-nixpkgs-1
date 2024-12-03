From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caper: init at 0.9
Date: Tue, 03 Dec 2024 13:46:28 +0000
Message-ID: <274558.rc1867749957@nixpkgs.nixlore.dev>
In-Reply-To: <274558.patch.640ef7805e2a@nixpkgs.nixlore.dev>
References: <274558@nixpkgs.nixlore.dev> <274558.patch.640ef7805e2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274558#discussion_r1867749957
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caper/package.nix b/pkgs/by-name/ca/caper/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-TSryjz0NrGdkc+6vmfBqsuVpV3N9FvteTFsVqpUcm0w=";
> +  };
> +
> +  nativeBuildInputs = [ ocaml ];
> +
> +  buildInputs = [
> +    ocamlPackages.ocamlbuild

```suggestion
  nativeBuildInputs = [
    ocaml
    ocamlPackages.ocamlbuild
  ];

  buildInputs = [
```
It is used during build, not runtime.
