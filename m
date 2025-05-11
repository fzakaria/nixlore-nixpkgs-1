From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval-aliases: split from eval
Date: Sun, 11 May 2025 09:21:32 +0000
Message-ID: <406113.rc2083463843@nixpkgs.nixlore.dev>
In-Reply-To: <406113.rc2083461970@nixpkgs.nixlore.dev>
References: <406113@nixpkgs.nixlore.dev> <406113.rc2083461970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406113#discussion_r2083463843
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval-aliases.yml b/.github/workflows/eval-aliases.yml
> @@ -0,0 +1,33 @@
> [...]
> +on:
> +  pull_request_target:
> +
> +permissions: {}
> +
> +jobs:
> +  get-merge-commit:
> +    uses: ./.github/workflows/get-merge-commit.yml

It could have just been the difference between marking a dependent job as "successful" or "skipped".

Aka, when it's a separate job, the `if` will be on the next job - and the status in CI will be "skipped", if it doesn't run at all. If you do it as a step, then the next step might be skipped, but the whole job will still show as successful. This could be quite misleading.

Edit: Or rather, replace "successful" with "failed" in the above.
