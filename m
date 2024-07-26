From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check-nixf-tidy.yml: init
Date: Fri, 26 Jul 2024 23:18:53 +0000
Message-ID: <330066.rc1693685216@nixpkgs.nixlore.dev>
In-Reply-To: <330066.patch.81755ffcdecd@nixpkgs.nixlore.dev>
References: <330066@nixpkgs.nixlore.dev> <330066.patch.81755ffcdecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330066#discussion_r1693685216
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-nixf-tidy.yml b/.github/workflows/check-nixf-tidy.yml
> @@ -0,0 +1,97 @@
> [...]
> +    types: [opened, synchronize, reopened, edited]
> +permissions:
> +  contents: read
> +
> +jobs:
> +  nixos:
> +    runs-on: ubuntu-latest
> +    # if: "github.repository_owner == 'NixOS' && !contains(github.event.pull_request.title, '[skip treewide]')"

Honestly I don't get why some workflows use `github.repository_owner == 'NixOS'` at all. It's really annoying when wanting to test the workflow, as you've discovered.

Notably I didn't add this to the [`pkgs/by-name` check workflow](https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/check-by-name.yml), and didn't hear anybody complain about it, so let's do the same here

```suggestion
    if: "!contains(github.event.pull_request.title, '[skip treewide]')"
```
