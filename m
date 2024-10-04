From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Fri, 04 Oct 2024 22:49:57 +0000
Message-ID: <336261.rc1788396839@nixpkgs.nixlore.dev>
In-Reply-To: <336261.rc1788222291@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.rc1788222291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1788396839
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/codeowners-validator/default.nix b/ci/codeowners-validator/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    })
> +    # Undoes part of the above PR: We don't want to require write access
> +    # to the repository, that's only needed for GitHub's native CODEOWNERS.
> +    # Furthermore, it removes an unneccessary check from the code
> +    # that breaks tokens generated for GitHub Apps.
> +    ./permissions.patch
> +    # Allows setting a custom CODEOWNERS path using the OWNERS_FILE env var
> +    ./owners-file-name.patch

Because the native CODEOWNERS requires people to have write access, the permission patch removing that check only makes sense when you don't use the native CODEOWNERS. The original purpose of the PR (https://github.com/mszostok/codeowners-validator/pull/222) was really just do do that write check, but here I'm mainly using it for just the side benefits of improved performance:

> Speeds up the users check by not querying for all organisation members (gets just a bit slow [if you have 3k members](https://github.com/orgs/NixOS/people)!), instead just query the users with access to the repository
