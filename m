From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Tue, 25 Jun 2024 17:10:49 +0000
Message-ID: <272380.rc1653221374@nixpkgs.nixlore.dev>
In-Reply-To: <272380.r2139303540@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.r2139303540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1653221374
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/setup-hook.sh b/pkgs/build-support/gradle/setup-hook.sh
> @@ -0,0 +1,47 @@
> [...]
> +gradle() {
> +    command gradle $gradleFlags "${gradleFlagsArray[@]}" "$@"
> +}
> +
> +gradleBuildPhase() {
> +    runHook preBuild
> +
> +    gradle ${enableParallelBuilding:+--parallel} "${gradleBuildTask:-assemble}"

In its current form, this makes it impossible to build multiple targets at once.

This works and shouldn't be too bad? You can even pass a list and Nix will lower it into a space separated string for you. 

```suggestion
    gradle ${enableParallelBuilding:+--parallel} ${gradleBuildTask:-assemble}
```
