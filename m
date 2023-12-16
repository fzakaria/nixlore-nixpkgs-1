From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 16 Dec 2023 00:46:58 +0000
Message-ID: <272380.rc1428615701@nixpkgs.nixlore.dev>
In-Reply-To: <272380.r1785073864@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.r1785073864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428615701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/update-deps.nix b/pkgs/build-support/gradle/update-deps.nix
> @@ -0,0 +1,154 @@
> [...]
> +    unset MITM_CACHE_KEYSTORE
> +    unset MITM_CACHE_KS_PWD
> +    function gradle() {
> +      ${gradle}/bin/gradle $gradleFlags "''${gradleFlagsArray[@]}" "''${gradleArgs[@]}" "$@"
> +    }
> +    export GRADLE_USER_HOME="$(mktemp -d)"
> +    export TERM=dumb
> +    trap "rm -rf '$GRADLE_USER_HOME'" EXIT

```suggestion
    trap "rm -rf '$GRADLE_USER_HOME'" SIGINT SIGTERM ERR EXIT
```

in case of errors we don't want to fill up the tmp directory
