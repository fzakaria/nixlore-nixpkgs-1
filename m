From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [24.11]: workflows/labels: skip for staging-next / haskell-updates / python-updates
Date: Sun, 04 May 2025 18:04:45 +0000
Message-ID: <404107.rc2072674887@nixpkgs.nixlore.dev>
In-Reply-To: <404107.rc2072663940@nixpkgs.nixlore.dev>
References: <404107@nixpkgs.nixlore.dev> <404107.rc2072663940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404107#discussion_r2072674887
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -20,6 +20,23 @@ jobs:
>      if: "github.repository_owner == 'NixOS' && !contains(github.event.pull_request.title, '[skip treewide]')"
>      steps:
>        - uses: actions/labeler@8558fd74291d67161a8a78ce36a881fa63b766a9 # v5.0.0
> +        if: "!(github.pull_request.head.repo == 'NixOS' && github.ref_protected)"

After one more fix, this works now. #401526 has the new workflow label.
