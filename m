From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update docs in ociTools, follow doc conventions
Date: Thu, 29 Feb 2024 15:14:25 +0000
Message-ID: <290886.rc1507748420@nixpkgs.nixlore.dev>
In-Reply-To: <290886.patch.c73de6fac35a@nixpkgs.nixlore.dev>
References: <290886@nixpkgs.nixlore.dev> <290886.patch.c73de6fac35a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290886#discussion_r1507748420
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/ocitools.section.md b/doc/build-helpers/images/ocitools.section.md
> @@ -1,37 +1,104 @@
> [...]
> +The nix store of the container will contain all referenced dependencies of the given command.
> +
> +This function has an assumption that the container will run on POSIX platforms, and sets configurations (such as the user running the process or certain mounts) according to this assumption.
> +Because of this, a container built with `buildContainer` will not work on Windows or other non-POSIX platforms without modifications to the container configuration.
> +These modifications aren't supported by `buildContainer`.
> +
> +For `linux` platforms, `buildContainer` also configures the following namespaces to isolate the OCI container from the global namespace:
> +`pid`, `network`, `mount`, `ipc`, and `uts`.

Would be good to have a link to some extra information on these namespaces. Also perhaps a mention of no user namespace being used.
