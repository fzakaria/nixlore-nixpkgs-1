From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: manage first-time contribution labels
Date: Sat, 21 Jun 2025 21:54:35 +0000
Message-ID: <417916.rc2160165320@nixpkgs.nixlore.dev>
In-Reply-To: <417916.patch.28f3b924036d@nixpkgs.nixlore.dev>
References: <417916@nixpkgs.nixlore.dev> <417916.patch.28f3b924036d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417916#discussion_r2160165320
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -221,35 +217,38 @@ jobs:
> [...]
> -                      ...context.repo,
> -                      issue_number: pull_request.number,
> -                      labels: added
> -                    })
> -                  }
> +                  // No need for an API request, if all labels are the same.
> +                  if (Object.keys(after).every(name => (before[name] ?? false) == after[name]))
> +                    return;

Should this log something? (e.g. debug or info)
