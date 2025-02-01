From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/request-reviews: request codeowners from parent folders
Date: Sat, 01 Feb 2025 11:16:24 +0000
Message-ID: <373527.rc1938255690@nixpkgs.nixlore.dev>
In-Reply-To: <373527.patch.1a6abb19cc2d@nixpkgs.nixlore.dev>
References: <373527@nixpkgs.nixlore.dev> <373527.patch.1a6abb19cc2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373527#discussion_r1938255690
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/request-reviews/get-code-owners.sh b/ci/request-reviews/get-code-owners.sh
> @@ -33,62 +33,70 @@ git -C "$gitRepo" show "$baseRef":"$ownersFile" > "$tmp"/codeowners
> [...]
> +            # Split up multiple owners, separated by arbitrary amounts of spaces
> +            IFS=" " read -r -a entries <<< "$owners"
> +
> +            for entry in "${entries[@]}"; do
> +                # GitHub technically also supports Emails as code owners,
> +                # but we can't easily support that, so let's not
> +                if [[ ! "$entry" =~ @(.*) ]]; then
> +                    echo -e "\e[33mCodeowner \"$entry\" for path $path is not valid: Must start with \"@\"\e[0m" >&2

The warn -> echo change is a left-over from local testing - it wouldn't find `warn` at all.

I'm not sure where this comes from - is this a GHA thing? I couldn't find any reference to this.
