From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/labels: add bottleneck for throttling
Date: Tue, 17 Jun 2025 13:10:10 +0000
Message-ID: <417512.rc2152237265@nixpkgs.nixlore.dev>
In-Reply-To: <417512.patch.4fe9129b7898@nixpkgs.nixlore.dev>
References: <417512@nixpkgs.nixlore.dev> <417512.patch.4fe9129b7898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417512#discussion_r2152237265
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -39,20 +39,53 @@ jobs:
> [...]
>      steps:
>        - name: Install dependencies
> -        run: npm install @actions/artifact
> +        run: npm install @actions/artifact bottleneck
> +
> +      - name: Log current API rate limits
> +        env:
> +          GH_TOKEN: ${{ github.token }}

Good catch!
