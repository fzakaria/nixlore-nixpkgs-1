From: "pirate" <pirate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] WIP: archivebox: 0.7.2 -> 0.8.6rc3; nixos/archivebox: init
Date: Fri, 17 Jan 2025 22:45:46 +0000
Message-ID: <354836.rc1920841829@nixpkgs.nixlore.dev>
In-Reply-To: <354836.patch.7fb073b9021a@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev> <354836.patch.7fb073b9021a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836#discussion_r1920841829
X-GitHub-Login: pirate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/archivebox/package.nix b/pkgs/by-name/ar/archivebox/package.nix
> @@ -12,110 +11,203 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  dontCheckRuntimeDeps = true;
> +
> +  # Dependencies are ordered the same way that upstream does in their pyproject.toml
> +  # So that it is easier to tell if dependencies are added/removed
> +  dependencies =

wow does nix really require redefining all these here, it cant just use some builtin to `pip install archivebox` and let the pip subsystem figure it out?

I was trying to move away from homebrew/apt/nix/etc. releases having duplicated `pyproject.toml` contents, because the next phase of ArchiveBox's evolution is that we're going to start dynamically installing plugin pip dependencies at runtime using `abx-pkg` via `archivebox install` https://github.com/ArchiveBox/abx-pkg/. (like Home Assistant, Nextcloud, etc.)
