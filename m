From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: init at 0.5.0
Date: Tue, 19 Nov 2024 12:24:31 +0000
Message-ID: <357237.rc1848258053@nixpkgs.nixlore.dev>
In-Reply-To: <357237.patch.ddb939709f59@nixpkgs.nixlore.dev>
References: <357237@nixpkgs.nixlore.dev> <357237.patch.ddb939709f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357237#discussion_r1848258053
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +      to be fast, efficient, simple to use and easily extensible. It is built
> +      on top of tokio, ratatui and the nucleo matcher used by the helix editor.
> +    '';
> +    homepage = "https://github.com/alexpasmantier/television";
> +    license = lib.licenses.mit;
> +    mainProgram = "tv";
> +    maintainers = with lib.maintainers; [ louis-thevenet ];
> +  };

Small nit but we should add newlines between the sections like this.

```suggestion
rustPlatform.buildRustPackage rec {
  pname = "television";
  version = "0.5.0";

  src = fetchFromGitHub {
    owner = "alexpasmantier";
    repo = pname;
    rev = "${version}";
    hash = "sha256-yi8lPm3zkmamN6gPlGfojNlIXM1cgSr1zL2zMNni5f0=";
  };

  cargoHash = "sha256-1SdyVtMjkfXH9iGew9i8xpx8WlUly4vIcKY3weeW3LQ=";

  meta = {
    description = "Television is a blazingly fast general purpose fuzzy finder";
    longDescription = ''
      Television is a blazingly fast general purpose fuzzy finder TUI written
      in Rust. It is inspired by the neovim telescope plugin and is designed
      to be fast, efficient, simple to use and easily extensible. It is built
      on top of tokio, ratatui and the nucleo matcher used by the helix editor.
    '';
    homepage = "https://github.com/alexpasmantier/television";
    license = lib.licenses.mit;
    mainProgram = "tv";
    maintainers = with lib.maintainers; [ louis-thevenet ];
  };
```
