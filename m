From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.straight: init at 0-unstable-2024-10-06
Date: Sun, 26 Jan 2025 19:22:05 +0000
Message-ID: <377062.rc1929847552@nixpkgs.nixlore.dev>
In-Reply-To: <377062.patch.bde4e0bd6907@nixpkgs.nixlore.dev>
References: <377062@nixpkgs.nixlore.dev> <377062.patch.bde4e0bd6907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377062#discussion_r1929847552
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/straight/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/straight/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "radian-software";
> +    repo = "straight.el";
> +    rev = "33fb4695066781c634ff1c3c81ba96e880deccf7";
> +    hash = "sha256-3NPVLTn0ka0RvSLXW9gDKam3xajp62/mLupc8uyatzo=";
> +  };
> +

It fails to build:
```console
> Straight unable to find required executable: "git"
```

Please at least make sure the build succeeds before creating a PR.  You can use this command in the Nixpkgs repo:

```bash
nix build -Lv --include nixpkgs=$PWD --file . emacs.pkgs.straight
```

```suggestion
  nativeBuildInputs = [ git ];
```
