From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: automatically maintain PR approval labels via a GH action
Date: Thu, 02 Nov 2023 11:35:09 +0000
Message-ID: <264633.rc1379966514@nixpkgs.nixlore.dev>
In-Reply-To: <264633.rc1379961640@nixpkgs.nixlore.dev>
References: <264633@nixpkgs.nixlore.dev> <264633.rc1379961640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264633#discussion_r1379966514
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/label-approved.yml b/.github/workflows/label-approved.yml
> @@ -0,0 +1,18 @@
> +name: Update Pull Request Approval Labels
> +on:
> +  pull_request_review:
> +  pull_request:
> +    types: [synchronize]
> +
> +permissions:
> +  issues: write

Thanks, I didn't look for the docs and I think I remembered from previous experiences with GH's API that the issues permission bit was enough here. Maybe actions are different?

The second link in there isn't really clear on whether both are needed or just one, but the `labels` workflow currently in nixpkgs seems to work fine with just `pull-requests: write`. Updating.
