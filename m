From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: automatically maintain PR approval labels via a GH action
Date: Thu, 02 Nov 2023 11:47:00 +0000
Message-ID: <264633.rc1379980369@nixpkgs.nixlore.dev>
In-Reply-To: <264633.patch.7fe2ded06a8b@nixpkgs.nixlore.dev>
References: <264633@nixpkgs.nixlore.dev> <264633.patch.7fe2ded06a8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264633#discussion_r1379980369
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/label-approved.yml b/.github/workflows/label-approved.yml
> @@ -0,0 +1,18 @@
> [...]
> +  label-approved:
> +    runs-on: ubuntu-latest
> +    if: "github.repository_owner == 'NixOS'"
> +    steps:
> +      - uses: nix-community/label-approved@v1
> +        with:
> +          github_token: ${{ secrets.GITHUB_TOKEN }}
> +          pr_number: ${{ github.event.issue.number || github.event.number }}

Testing a pull_request_review with the attempted fix.

(Sorry, testing GitHub actions is a pain.)
