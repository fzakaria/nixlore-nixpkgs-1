From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pulumiPackages: move implementation to pkgs/by-name
Date: Tue, 25 Mar 2025 15:37:01 +0000
Message-ID: <386789.rc2012391621@nixpkgs.nixlore.dev>
In-Reply-To: <386789.rc1996375830@nixpkgs.nixlore.dev>
References: <386789@nixpkgs.nixlore.dev> <386789.rc1996375830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386789#discussion_r2012391621
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulumi/extra/pulumi-test-hook.sh b/pkgs/by-name/pu/pulumi/extra/pulumi-test-hook.sh
> @@ -0,0 +1,13 @@
> [...]
> +    export USER=${USER-nixbld} HOME=${HOME-$tmpdir}
> +    export PULUMI_HOME=$tmpdir/.pulumi
> +    export PULUMI_CONFIG_PASSPHRASE=5up3r53cr37
> +    export PULUMI_SKIP_UPDATE_CHECK=1
> +    export PULUMI_DISABLE_AUTOMATIC_PLUGIN_ACQUISITION=1
> +    pulumi login "file://$tmpdir"
> +    pulumi stack init -- "${pulumiStackName-nixpkgs}"
> +}

Done. Quotes are fine. Note that this hook is defined in [`extra` argument](https://github.com/NixOS/nixpkgs/blob/7105ae3957700a9646cc4b766f5815b23ed0c682/lib/customisation.nix#L623-L627) of `makeScopeWithSplicing'` and therefore is not exposed in the resulting package set, so I’ve added `testers.shellcheck` to the `pulumi.passthru.tests`.
