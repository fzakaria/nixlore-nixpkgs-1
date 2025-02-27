From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: Drop init-deps.gradle script
Date: Thu, 27 Feb 2025 08:47:19 +0000
Message-ID: <383115.rc1973136258@nixpkgs.nixlore.dev>
In-Reply-To: <383115.rc1966458637@nixpkgs.nixlore.dev>
References: <383115@nixpkgs.nixlore.dev> <383115.rc1966458637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383115#discussion_r1973136258
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/update-deps.nix b/pkgs/development/tools/build-managers/gradle/update-deps.nix
> @@ -143,6 +142,9 @@ lib.makeOverridable (
>          NIX_BUILD_SHELL=${runtimeShell} nix-shell --pure --run ${gradleScript} ${nixShellKeep} ${sourceDrvPath}
>        fi${lib.optionalString silent " >&2"}
>        kill -s SIGINT "$MITM_CACHE_PID"
> +      # Remove entries for requests Gradle made to keyservers in order to look up signing keys

Updated mitm-cache to 1.1.2 and used the new forget flag.
