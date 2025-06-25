From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/labels: label stale issues
Date: Wed, 25 Jun 2025 13:42:35 +0000
Message-ID: <419878.rc2166755380@nixpkgs.nixlore.dev>
In-Reply-To: <419878.rc2166750560@nixpkgs.nixlore.dev>
References: <419878@nixpkgs.nixlore.dev> <419878.rc2166750560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419878#discussion_r2166755380
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -30,7 +30,7 @@ concurrency:
>  # Labels will most likely not exist in forks, yet. For this case,
>  # we add the issues permission only here.
>  permissions:
> -  issues: write # needed to create *new* labels
> +  issues: write

The action *does not close* anything.

The comment was previously added there, because we were only operating on pull requests, but still needed issues privileges. To clarify *why* we needed those, this comment was added. That's to create *entirely new* labels (not add existing labels).

So now the pull_requests and issues permissions are on-par, they are there for the same reason: We actually label both of them. That's why I just removed the old comment.
