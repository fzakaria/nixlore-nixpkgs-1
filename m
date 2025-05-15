From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 06:30:44 +0000
Message-ID: <406825.rc2090379987@nixpkgs.nixlore.dev>
In-Reply-To: <406825.patch.03682f30e544@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.patch.03682f30e544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2090379987
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -307,7 +322,8 @@ in
>      singleSystem
>      combine
>      compare
> -    # The above three are used by separate VMs in a GitHub workflow,
> +    releaseChecks
> +    # The above five are used by separate VMs in a GitHub workflow,

Actually... the "above three" were correct again *by accident*. That's because `attrspathsSuperset` is not used anymore ever since we moved the attrpaths collection into each matrix job.

This also makes me wonder whether we still need to expose `attrpathsSuperset` at all.
