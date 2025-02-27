From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: Drop init-deps.gradle script
Date: Thu, 27 Feb 2025 17:22:24 +0000
Message-ID: <383115.rc1974035815@nixpkgs.nixlore.dev>
In-Reply-To: <383115.rc1966458637@nixpkgs.nixlore.dev>
References: <383115@nixpkgs.nixlore.dev> <383115.rc1966458637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383115#discussion_r1974035815
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/update-deps.nix b/pkgs/development/tools/build-managers/gradle/update-deps.nix
> @@ -143,6 +142,9 @@ lib.makeOverridable (
>          NIX_BUILD_SHELL=${runtimeShell} nix-shell --pure --run ${gradleScript} ${nixShellKeep} ${sourceDrvPath}
>        fi${lib.optionalString silent " >&2"}
>        kill -s SIGINT "$MITM_CACHE_PID"
> +      # Remove entries for requests Gradle made to keyservers in order to look up signing keys

Hmm It's not clear why, but I'm getting multiple entries with the same key on the latest update:

```
> nix build .#jabref.mitmCache.updateScript && ./result
FAILURE: Build failed with an exception.

* What went wrong:
Multiple entries with same key: com.tobiasdiez:easybind:2.2.1-SNAPSHOT=org.gradle.api.internal.artifacts.verification.model.ImmutableComponentVerificationMetadata@2fd1d69b and com.tobiasdiez:easybind:2.2.1-SNAPSHOT=org.gradle.api.internal.artifacts.verification.model.ImmutableComponentVerificationMetadata@fb625c0

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.12.1/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 17s
3 actionable tasks: 1 executed, 2 up-to-date
```
