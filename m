From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use GHA eval to assign rebuild labels
Date: Thu, 28 Nov 2024 19:49:35 +0000
Message-ID: <359704.rc1862638724@nixpkgs.nixlore.dev>
In-Reply-To: <359704.rc1861657301@nixpkgs.nixlore.dev>
References: <359704@nixpkgs.nixlore.dev> <359704.rc1861657301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359704#discussion_r1862638724
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -124,18 +150,71 @@ jobs:
> [...]
> -          path: result/*
> +          path: prResult/*
> +
> +      - name: Get base run id
> +        if: needs.attrs.outputs.baseSha
> +        id: baseRunId
> +        run: |
> +          set -e

Yeah [you're right](https://docs.github.com/en/actions/writing-workflows/workflow-syntax-for-github-actions#jobsjob_idstepsshell), now removed
