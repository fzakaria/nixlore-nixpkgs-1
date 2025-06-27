From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/labels: a few fixes
Date: Fri, 27 Jun 2025 07:36:51 +0000
Message-ID: <420455.rc2171039460@nixpkgs.nixlore.dev>
In-Reply-To: <420455.patch.181802791664@nixpkgs.nixlore.dev>
References: <420455@nixpkgs.nixlore.dev> <420455.patch.181802791664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420455#discussion_r2171039460
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -65,6 +65,7 @@ jobs:
>          uses: actions/github-script@60a0d83039c74a4aee543508d2ffcb1c3799cdea # v7.0.1
>          with:
>            github-token: ${{ steps.app-token.outputs.token || github.token }}
> +          retries: 3

> By default, the following status codes will not be retried: `400, 401, 403, 404, 422`

This seems reasonable.

https://github.com/actions/github-script#retries
