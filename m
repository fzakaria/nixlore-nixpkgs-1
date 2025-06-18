From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: manage first-time contribution labels
Date: Wed, 18 Jun 2025 17:54:44 +0000
Message-ID: <417916.rc2155189684@nixpkgs.nixlore.dev>
In-Reply-To: <417916.patch.28f3b924036d@nixpkgs.nixlore.dev>
References: <417916@nixpkgs.nixlore.dev> <417916.patch.28f3b924036d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417916#discussion_r2155189684
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -222,6 +222,7 @@ jobs:
>                        '12.approvals: 2': approvals.size == 2,
>                        '12.approvals: 3+': approvals.size >= 3,
>                        '12.approved-by: package-maintainer': Array.from(maintainers).some(m => approvals.has(m)),
> +                      '12. first-time contribution': pull_request.author_association == 'FIRST_TIME_CONTRIBUTOR',

@Janik-Haag could you have a look at this line, please? How does it compare to what you did in https://github.com/NixOS/first-time-contribution-tagger/blob/main/src/first_time_contribution_tagger/pullRequest.py?

It seems much more complicated there. Could be because, this field was not available back when you wrote that. Or could be because the simple approach used here is inherently flawed?
