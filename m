From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: Catch empty conclusion
Date: Wed, 18 Dec 2024 03:11:34 +0000
Message-ID: <366049.rc1889548925@nixpkgs.nixlore.dev>
In-Reply-To: <366049.patch.79dca9a64619@nixpkgs.nixlore.dev>
References: <366049@nixpkgs.nixlore.dev> <366049.patch.79dca9a64619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366049#discussion_r1889548925
X-GitHub-Login: paparodeo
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

this looks slightly odd -- perhaps I'm not understanding something but maybe it should be:
```suggestion
          while [[ "$conclusion" == null || "$conclusion" == "" ]]; do
```
?
