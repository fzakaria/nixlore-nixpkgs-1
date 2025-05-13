From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Tue, 13 May 2025 20:03:35 +0000
Message-ID: <406825.rc2087542828@nixpkgs.nixlore.dev>
In-Reply-To: <406825.patch.be3b40fe0c2d@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.patch.be3b40fe0c2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2087542828
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -19,6 +19,42 @@ jobs:
>    get-merge-commit:
>      uses: ./.github/workflows/get-merge-commit.yml
>  
> +  release-checks:

Since this job doesn't depend on any other in this file (except get-merge-commit, which can be used anywhere) and also no other job depends on it, I think it's better to put it into a separate workflow.

(In #406113 I did the same split for the aliases job)
