From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/auto-merge{,-enable,-abort}: init
Date: Wed, 18 Oct 2023 10:43:21 +0000
Message-ID: <261800.rc1363654576@nixpkgs.nixlore.dev>
In-Reply-To: <261800.patch.1d0de5bd685c@nixpkgs.nixlore.dev>
References: <261800@nixpkgs.nixlore.dev> <261800.patch.1d0de5bd685c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261800#discussion_r1363654576
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/auto-merge.yml b/.github/workflows/auto-merge.yml
> @@ -0,0 +1,37 @@
> [...]
> +
> +jobs:
> +  auto-merge:
> +    permissions:
> +      contents: write # for devmasx/merge-branch to merge branches
> +      pull-requests: write # for peter-evans/create-or-update-comment to create or update comment
> +    name: auto merge
> +    if: github.repository_owner == 'NixOS' && github.event.pull_request.merged == false && contains(github.event.pull_request.labels.*.name, 'auto-merge') && github.event.check_suite.conclusion == 'success'

I *think* that check_suite events contain the SHA of the commit for which they were ran. Maybe this is something we could use for merge-branch to additionally make sure that we're merging the right thing?
