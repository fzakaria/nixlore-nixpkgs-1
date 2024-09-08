From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Sun, 08 Sep 2024 13:19:40 +0000
Message-ID: <339197.rc1749230842@nixpkgs.nixlore.dev>
In-Reply-To: <339197.rc1747750895@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev> <339197.rc1747750895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#discussion_r1749230842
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

I don't think this will work. The groovy file is not [a script](https://github.com/NixOS/nixpkgs/blob/e1781b7c74f9f8e9606a6f9e422c4b51c6c49540/pkgs/stdenv/generic/setup.sh#L497) (and it's not about the firste line in the file but rather a string constant that is problematic) but `patchShebang` [wants](https://github.com/NixOS/nixpkgs/blob/19d4f7dc485f74109bd66ef74231285ff797a823/pkgs/build-support/setup-hooks/patch-shebangs.sh#L51) one.
