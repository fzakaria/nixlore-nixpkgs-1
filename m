From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: add zizmor check and configuration
Date: Mon, 27 Oct 2025 15:04:32 +0000
Message-ID: <396451.rc2466035481@nixpkgs.nixlore.dev>
In-Reply-To: <396451.rc2465719488@nixpkgs.nixlore.dev>
References: <396451@nixpkgs.nixlore.dev> <396451.rc2465719488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396451#discussion_r2466035481
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/zizmor.yml b/.github/zizmor.yml
> @@ -0,0 +1,12 @@
> [...]
> +# instead of adding ignore comments. Note that zizmor cannot ignore by line-within-a-string, so
> +# there are some ignore items that encompass multiple problems within one `run` block. An issue
> +# tracking this is at https://github.com/woodruffw/zizmor/issues/648.
> +#
> +# For more info, see the documentation: https://woodruffw.github.io/zizmor/usage/#ignoring-results
> +
> +rules:
> +  dangerous-triggers:

We will very likely have more `workflow_run` and also `issue_comment` soon. All of which are giving access to secrets, yes.

The default assumption for everything in CI *must* be that it will run in these contexts, where elevated permissions are possible and secrets are available.

To put it differently: Of the 16 workflow files we have, only *two* workflow files can be considered "safe" according to the "dangerous triggers" definition. All other 14 workflow files have access to secrets and permissions.
