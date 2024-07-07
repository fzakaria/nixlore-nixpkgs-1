From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sun, 07 Jul 2024 20:31:14 +0000
Message-ID: <272380.rc1667759412@nixpkgs.nixlore.dev>
In-Reply-To: <272380.patch.c12b2a0b196a@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.patch.c12b2a0b196a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1667759412
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gradle.section.md b/doc/languages-frameworks/gradle.section.md
> @@ -0,0 +1,199 @@
> [...]
> +- Run the derivation's `unpackPhase`, `patchPhase`, `configurePhase`
> +- Run the derivation's `gradleUpdateScript` (the Gradle setup hook sets
> +  a default value for it, which runs `preBuild`, `preGradleUpdate`
> +  hooks, fetches the dependencies using `gradleUpdateTask`, and finally
> +  runs the `postGradleUpdate` hook)
> +- Finally, store all of the fetched files' hashes in the lockfile. They
> +  may be `.jar`/`.pom` files from Maven repositories, or they may be
> +  files otherwise used for building the package.

It's unclear that this describes the internal operation of the update script; it reads like this is something users would have to do themselves.
