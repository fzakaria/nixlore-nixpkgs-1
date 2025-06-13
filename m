From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/{labels,reviewers}: fix concurrency groups for nested workflows
Date: Fri, 13 Jun 2025 13:56:36 +0000
Message-ID: <416448.rc2145161042@nixpkgs.nixlore.dev>
In-Reply-To: <416448.patch.6793e238faef@nixpkgs.nixlore.dev>
References: <416448@nixpkgs.nixlore.dev> <416448.patch.6793e238faef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416448#discussion_r2145161042
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -7,19 +7,14 @@ name: "Label PR"
> [...]
>      workflows:
>        - Review dismissed
>        - Review submitted
>      types: [completed]
>  
>  concurrency:
> -  group: ${{ inputs.caller }}-${{ github.workflow }}-${{ github.event_name }}-${{ github.head_ref || github.run_id }}
> +  group: Labels-${{ github.workflow }}-${{ github.event_name }}-${{ github.head_ref || github.run_id }}

Do we want a comment clarifying that the seeminly repeated workflow name is actually intended. I could imagine a PR in the future removing `Lables-` string because it _should_ be the same as `${ github.workflow }}` :grin: 

My wording is horrible, but maybe you could come up with something better:

> Hardcode `Labels` because `github.workflow` is the calling workflow, which may or may not be a different workflow

On the other hand, this may not really be needed, as it is documented by git-blame.
