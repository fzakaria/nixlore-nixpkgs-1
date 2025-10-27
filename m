From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: add zizmor check and configuration
Date: Mon, 27 Oct 2025 03:22:16 +0000
Message-ID: <396451.rc2464340892@nixpkgs.nixlore.dev>
In-Reply-To: <396451.patch.65bb095948c3@nixpkgs.nixlore.dev>
References: <396451@nixpkgs.nixlore.dev> <396451.patch.65bb095948c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396451#discussion_r2464340892
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/periodic-merge.yml b/.github/workflows/periodic-merge.yml
> @@ -32,6 +35,8 @@ jobs:
>            permission-pull-requests: write
>  
>        - uses: actions/checkout@08c6903cd8c0fde910a37f88322edcfb5dd907a8 # v5.0.0
> +        with:
> +          persist-credentials: false

Similar to the backport workflow, we pass a token to devmasx/merge-branch in this workflow. Hopefully, that action uses it correctly, without relying on impure git config.
