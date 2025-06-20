From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/pr: preparation for required status checks
Date: Fri, 20 Jun 2025 10:13:15 +0000
Message-ID: <417957.rc2158572650@nixpkgs.nixlore.dev>
In-Reply-To: <417957.rc2156726299@nixpkgs.nixlore.dev>
References: <417957@nixpkgs.nixlore.dev> <417957.rc2156726299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417957#discussion_r2158572650
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/push.yml b/.github/workflows/push.yml
> @@ -18,12 +18,32 @@ on:
> [...]
> +        with:
> +          sparse-checkout: |
> +            ci/supportedSystems.json
> +
> +      - name: Load supported systems
> +        id: systems
> +        run: |
> +          echo "systems=$(jq -c <ci/supportedSystems.json)" >> "$GITHUB_OUTPUT"

What I mean is, that the first part of this is already the checkout. We can't take that away. So the only thing that would actually be left to "re-use" as an action is the `echo system=...` line. So, we'd be saving essentially a single line, but would need to create another separate action. I'd say this would probably be a net-loss at this stage.
