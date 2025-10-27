From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: add zizmor check and configuration
Date: Mon, 27 Oct 2025 13:50:57 +0000
Message-ID: <396451.rc2465760943@nixpkgs.nixlore.dev>
In-Reply-To: <396451.rc2465719488@nixpkgs.nixlore.dev>
References: <396451@nixpkgs.nixlore.dev> <396451.rc2465719488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396451#discussion_r2465760943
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

One of the 3 factors, yes. Since we can not get rid of `pull_request_target`, we must focus on the other two instead. That trigger being dangerous means we must use it in the safest way possible. We do use explicit `trusted/` and `untrusted/` folders for all the checkouts to make it obvious when untrusted code is executed. And we committed to move away from Bash recently. I think we're in a good spot.
