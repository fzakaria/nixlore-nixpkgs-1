From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Tue, 10 Sep 2024 06:55:31 +0000
Message-ID: <339197.rc1751365328@nixpkgs.nixlore.dev>
In-Reply-To: <339197.rc1747750895@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev> <339197.rc1747750895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#discussion_r1751365328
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

IMHO, there is no resulting file that could be patched. `nextflow` generates the shell script on the fly (I believe this happens [here](https://github.com/nextflow-io/nextflow/blob/6e866ae81ff3bf8a9729e9dbaa9dd89afcb81a4b/modules/nextflow/src/main/groovy/nextflow/executor/local/LocalTaskHandler.groovy#L134)). Note that nextflow is a workflow engine, it generates a task graph and executes the tasks. A task is eventually only a (generated) script. This script is then executed. The string constant ("/bin/bash") is also used at other locations ([ex](https://github.com/nextflow-io/nextflow/blob/master/modules/nextflow/src/main/groovy/nextflow/processor/TaskBean.groovy#L136)).
