From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pulumiPackages: move implementation to pkgs/by-name
Date: Fri, 14 Mar 2025 22:34:40 +0000
Message-ID: <386789.rc1996375830@nixpkgs.nixlore.dev>
In-Reply-To: <386789.patch.16aef35e9d34@nixpkgs.nixlore.dev>
References: <386789@nixpkgs.nixlore.dev> <386789.patch.16aef35e9d34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386789#discussion_r1996375830
X-GitHub-Login: wolfgangwalther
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

We've been trying to run shellcheck on the hook files that we worked on in the last couple of months, could you do the same here? I assume it will complain about a few missing quotes.
