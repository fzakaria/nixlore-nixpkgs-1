From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: add zizmor check and configuration
Date: Mon, 27 Oct 2025 03:16:42 +0000
Message-ID: <396451.rc2464336234@nixpkgs.nixlore.dev>
In-Reply-To: <396451.patch.65bb095948c3@nixpkgs.nixlore.dev>
References: <396451@nixpkgs.nixlore.dev> <396451.patch.65bb095948c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396451#discussion_r2464336234
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
> @@ -40,6 +40,7 @@ jobs:
>          with:
>            ref: ${{ github.event.pull_request.head.sha }}
>            token: ${{ steps.app-token.outputs.token }}
> +          persist-credentials: false

We'll have to monitor in case any workflow was actually relying on the checkout action configuring git credentials.

Here, we explicitly pass a token to the backport action, so _hopefully_ it uses that when pushing (not _just_ when creating the PR).
