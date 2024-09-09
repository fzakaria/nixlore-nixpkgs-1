From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Mon, 09 Sep 2024 06:48:26 +0000
Message-ID: <339197.rc1749658441@nixpkgs.nixlore.dev>
In-Reply-To: <339197.rc1747750895@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev> <339197.rc1747750895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#discussion_r1749658441
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/nextflow/default.nix b/pkgs/development/interpreters/nextflow/default.nix
> @@ -1,54 +1,102 @@
> [...]
> +  patches = [ ./add-build-dependencies.patch ];
> +
> +  postPatch = ''
> +    # Ironically, replacing 'bin/bash' by '/usr/bin/env [-S]' would work when
> +    # actually using `nextflow` (in NixOS). However, that invocation fails
> +    # within any Nix build environment (because there is no /usr/...). Thus,
> +    # invoking `nextflow` within nixpkgs would be impossible.
> +    substituteInPlace modules/nextflow/src/main/groovy/nextflow/executor/BashWrapperBuilder.groovy \

@chayleaf My, maybe we are misunderstanding each other. The line I have to patch is this [here](https://github.com/nextflow-io/nextflow/blob/6e866ae81ff3bf8a9729e9dbaa9dd89afcb81a4b/modules/nextflow/src/main/groovy/nextflow/executor/BashWrapperBuilder.groovy#L87). This is not a shebang and it is neither used as one (i.e. not copied into a template file). From how I understand `patchShebang` (the bash function) works, it will not patch that file, no matter when/how I invoke it. It is not designed to replace arbitrary occurrences of strings that resemble a shebang within a given file but only the first line in "scripts" (see my links above).
