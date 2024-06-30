From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sun, 30 Jun 2024 08:24:31 +0000
Message-ID: <272380.rc1660100446@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1660100446
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/setup-hook.sh b/pkgs/build-support/gradle/setup-hook.sh
> @@ -0,0 +1,52 @@
> [...]
> +
> +    runHook postBuild
> +}
> +
> +gradleCheckPhase() {
> +    runHook preCheck
> +
> +    gradle ${enableParallelChecking:+--parallel} "${gradleCheckTask:-test}"

```suggestion
    gradle ${enableParallelChecking:+--parallel} ${gradleCheckTask:-test}
```

same as on line 29 (allow using multiple check tasks)
