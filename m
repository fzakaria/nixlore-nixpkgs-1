From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Mon, 09 Sep 2024 16:28:01 +0000
Message-ID: <339197.rc1750567945@nixpkgs.nixlore.dev>
In-Reply-To: <339197.rc1747750895@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev> <339197.rc1747750895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#discussion_r1750567945
X-GitHub-Login: chayleaf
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

you can patch the resulting bash wrapper instead of the groovy file
