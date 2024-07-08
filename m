From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Mon, 08 Jul 2024 01:35:19 +0000
Message-ID: <272380.rc1667843157@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1667759412@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1667759412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1667843157
X-GitHub-Login: chayleaf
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

changed from "the update script flow" to "the update script does the following"
