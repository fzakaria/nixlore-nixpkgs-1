From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qmllint hook 3: the hookening
Date: Mon, 23 Feb 2026 12:41:47 +0000
Message-ID: <318190.rc2840666469@nixpkgs.nixlore.dev>
In-Reply-To: <318190.patch.3bf79057217f@nixpkgs.nixlore.dev>
References: <318190@nixpkgs.nixlore.dev> <318190.patch.3bf79057217f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318190#discussion_r2840666469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/lib/qmllint-hook.sh b/pkgs/kde/lib/qmllint-hook.sh
> @@ -0,0 +1,53 @@
> [...]
> +              exit 1
> +          fi
> +      done
> +    fi
> +}
> +
> +if [ -z "${dontQmlLint-}" ]; then
> +    postInstallCheckHooks+=('qmlLintCheck')

Should we make sure to only add it once? Maybe propagatedBuildInputs or so could trigger that it is added multiple times?
