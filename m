From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/codeowners-v2: only request if PR is still opened
Date: Sun, 04 May 2025 13:28:35 +0000
Message-ID: <403930.rc2072618955@nixpkgs.nixlore.dev>
In-Reply-To: <403930.rc2072615085@nixpkgs.nixlore.dev>
References: <403930@nixpkgs.nixlore.dev> <403930.rc2072615085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403930#discussion_r2072618955
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/codeowners-v2.yml b/.github/workflows/codeowners-v2.yml
> @@ -90,7 +90,7 @@ jobs:
>    request:
>      name: Request
>      runs-on: ubuntu-24.04
> -    if: github.repository_owner == 'NixOS'
> +    if: github.repository_owner == 'NixOS' && github.event.pull_request.state == 'open'

https://github.com/NixOS/nixpkgs/blob/bbf7d1e98eb51d54fa95554e53a031d30c620def/.github/workflows/codeowners-v2.yml#L25-L27

As far as I understand, the `edited` event can still be triggered even after the PR is closed.
It seems the CI failed in a similar situation before.

https://github.com/NixOS/nixpkgs/actions/workflows/codeowners-v2.yml?query=is%3Afailure

https://github.com/NixOS/nixpkgs/actions/runs/14820796659/job/41607435794

```
fatal: couldn't find remote ref git-unroll
```

https://github.com/NixOS/nixpkgs/actions/runs/14799646337/job/41555149941

```
fatal: couldn't find remote ref pytest-postgresql-darwin
```
