From: "pirate" <pirate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] WIP: archivebox: 0.7.2 -> 0.8.6rc3; nixos/archivebox: init
Date: Fri, 17 Jan 2025 23:06:07 +0000
Message-ID: <354836.rc1920854705@nixpkgs.nixlore.dev>
In-Reply-To: <354836.rc1920841829@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev> <354836.rc1920841829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836#discussion_r1920854705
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

> means unless every dependency is pinned to a specific version, there's no way to ensure that malicious versions of a package aren't pulled

Plugins can pin exact versions of all subdepdencies, though usually they define ranges. You can avoid getting random packages by ensuring the environment has the packages you *do* want installed first. `archivebox install` wont fetch anything if you already have a valid pinned version of a dependency installed, and can check with `archivebox install --dry-run`.
https://github.com/user-attachments/assets/fef53ca9-7baf-428d-9d74-0d1513f2351d

nix is welcome override that behavior and pin every plugin sub-dependencies, that up to you and up to each ecosystem to decide. It is a significant amount of extra work though, so I just wanted you to be aware of the v0.8 instability mostly + our plans for the future.

At some point [`abx-pkg`](https://github.com/ArchiveBox/abx-pkg/) will likely get a nix adapter so we can also support installing plugin dependencies using nix from within ArchiveBox, but that's still a ways away.
