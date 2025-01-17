From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] WIP: archivebox: 0.7.2 -> 0.8.6rc3; nixos/archivebox: init
Date: Fri, 17 Jan 2025 22:53:02 +0000
Message-ID: <354836.rc1920846777@nixpkgs.nixlore.dev>
In-Reply-To: <354836.rc1920841829@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev> <354836.rc1920841829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836#discussion_r1920846777
X-GitHub-Login: pyrox0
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

Ideally, we wouldn't need to redefine all of this, however, there's not currently a mechanism in nix to autogenerate these, and due to the declarative nature of Nix(plus the inability to fetch things from the internet during builds), there's not a way to do this. I'm looking into a method to declare plugins that allows them to be automatically installed and then also pull their dependencies into the environment as well, but that would again need to be declared in Nix.

Also, as an aside, from a user's perspective, dynamically installing plugin dependencies at runtime would be non-ideal. That means unless every dependency is pinned to a specific version, there's no way to ensure that malicious versions of a package aren't pulled. That's part of what I like with Nix's approach, where everything is the same version every time because of the declarative and reproducible aspects of it.
