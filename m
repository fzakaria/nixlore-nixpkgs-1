From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sun, 07 Jul 2024 20:40:51 +0000
Message-ID: <272380.rc1667760706@nixpkgs.nixlore.dev>
In-Reply-To: <272380.r2161918933@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.r2161918933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1667760706
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/setup-hook.sh b/pkgs/build-support/gradle/setup-hook.sh
> @@ -0,0 +1,61 @@
> [...]
> +gradle() {
> +    command gradle $gradleFlags "${gradleFlagsArray[@]}" "$@"
> +}
> +
> +gradleBuildPhase() {
> +    runHook preBuild
> +
> +    gradle ${enableParallelBuilding:+--parallel} ${gradleBuildTask:-assemble}

Am I reading this correctly that `--parallel` is not passed by default?

Gradle should probably enable it by default, same as cmake or meson.
