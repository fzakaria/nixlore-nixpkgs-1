From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: manage first-time contribution labels
Date: Sun, 22 Jun 2025 12:13:33 +0000
Message-ID: <417916.rc2160319637@nixpkgs.nixlore.dev>
In-Reply-To: <417916.rc2155189684@nixpkgs.nixlore.dev>
References: <417916@nixpkgs.nixlore.dev> <417916.rc2155189684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417916#discussion_r2160319637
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

Oh thanks for digging all that out :)

I went with `[ 'NONE', 'FIRST_TIMER', 'FIRST_TIME_CONTRIBUTOR' ].includes(pull_request.author_association)`, which seems to make the most sense to me. If GitHub ever adds some other association types, this should be safer in general.
