From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: Catch empty conclusion
Date: Wed, 18 Dec 2024 03:15:10 +0000
Message-ID: <366049.rc1889550823@nixpkgs.nixlore.dev>
In-Reply-To: <366049.rc1889548925@nixpkgs.nixlore.dev>
References: <366049@nixpkgs.nixlore.dev> <366049.rc1889548925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366049#discussion_r1889550823
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -165,7 +165,7 @@ jobs:
>            runId=$(jq .id <<< "$run")
>            conclusion=$(jq -r .conclusion <<< "$run")
> 
> -          while [[ "$conclusion" == null ]]; do
> +          while [[ "$conclusion" == null && "$conclusion" != "" ]]; do

I thought this was so simple it doesn't even need testing, and still I messed up :sweat_smile:
