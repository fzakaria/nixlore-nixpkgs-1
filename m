From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/periodic-merge: merge merge-base into haskell-updates
Date: Tue, 24 Dec 2024 14:32:13 +0000
Message-ID: <367709.rc1896793758@nixpkgs.nixlore.dev>
In-Reply-To: <367709.patch.ef01a277f11f@nixpkgs.nixlore.dev>
References: <367709@nixpkgs.nixlore.dev> <367709.patch.ef01a277f11f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367709#discussion_r1896793758
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/periodic-merge-haskell-updates.yml b/.github/workflows/periodic-merge-haskell-updates.yml
> @@ -0,0 +1,59 @@
> [...]
> +          target_branch: haskell-updates
> +          github_token: ${{ secrets.GITHUB_TOKEN }}
> +
> +      - name: Comment on failure
> +        uses: peter-evans/create-or-update-comment@71345be0265236311c031f5c7866368bd1eff043 # v4.0.0
> +        if: ${{ failure() }}
> +        with:
> +          issue-number: 105153

I am uncertain whether it would maybe make sense to pick a different PR here. I would like to subscribe to a PR were I get notified about haskell-updates issues but I am not so much interested in other staging problems.
