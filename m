From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/backport: only trigger on backport labels
Date: Sun, 04 May 2025 17:13:13 +0000
Message-ID: <404132.rc2072665446@nixpkgs.nixlore.dev>
In-Reply-To: <404132.rc2072663843@nixpkgs.nixlore.dev>
References: <404132@nixpkgs.nixlore.dev> <404132.rc2072663843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404132#discussion_r2072665446
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
> @@ -14,7 +14,7 @@ permissions: {}
>  jobs:
>    backport:
>      name: Backport Pull Request
> -    if: github.repository_owner == 'NixOS' && github.event.pull_request.merged == true && (github.event_name != 'labeled' || startsWith('backport', github.event.label.name))
> +    if: github.repository_owner == 'NixOS' && github.event.pull_request.merged == true && (github.pull_request.action != 'labeled' || startsWith(github.event.label.name, 'backport'))

Fix in #404157.
