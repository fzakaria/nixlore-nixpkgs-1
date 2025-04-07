From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: add zizmor check and configuration
Date: Mon, 07 Apr 2025 18:15:10 +0000
Message-ID: <396451.rc2031763901@nixpkgs.nixlore.dev>
In-Reply-To: <396451.patch.1a9867167dd7@nixpkgs.nixlore.dev>
References: <396451@nixpkgs.nixlore.dev> <396451.patch.1a9867167dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396451#discussion_r2031763901
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/zizmor.yml b/.github/zizmor.yml
> @@ -0,0 +1,46 @@
> [...]
> +# tracking this is at https://github.com/woodruffw/zizmor/issues/648.
> +#
> +# For more info, see the documentation: https://woodruffw.github.io/zizmor/usage/#ignoring-results
> +
> +rules:
> +  # These are all of our uses of "dangerous triggers," which in our case is basically
> +  # always `pull_request_trigger`. We've taken care to use this sparingly and with
> +  # care, but please think twice before adding a new usage here!

(not blocking)

I don't really agree with the sentiment in that comment.. but I also don't agree with the tool labeling all uses of `pull_request_target` as "dangerous" in the first place.

The list below is far from "using this sparingly". It's almost everywhere. And for good reason.

Can we disable this rule entirely instead of having to maintain such an odd exclusion list?
