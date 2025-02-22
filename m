From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: Drop init-deps.gradle script
Date: Sat, 22 Feb 2025 06:52:27 +0000
Message-ID: <383115.rc1966458637@nixpkgs.nixlore.dev>
In-Reply-To: <383115.patch.d746fb0d33f0@nixpkgs.nixlore.dev>
References: <383115@nixpkgs.nixlore.dev> <383115.patch.d746fb0d33f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383115#discussion_r1966458637
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/update-deps.nix b/pkgs/development/tools/build-managers/gradle/update-deps.nix
> @@ -143,6 +142,9 @@ lib.makeOverridable (
>          NIX_BUILD_SHELL=${runtimeShell} nix-shell --pure --run ${gradleScript} ${nixShellKeep} ${sourceDrvPath}
>        fi${lib.optionalString silent " >&2"}
>        kill -s SIGINT "$MITM_CACHE_PID"
> +      # Remove entries for requests Gradle made to keyservers in order to look up signing keys

can this be a regex flag to mitm-cache?

edit: apparently it couldn't, but I pushed 0.1.2 which adds a `--forget` flag that should cover this use case, the version bump should be very simple as it's just a minor change
