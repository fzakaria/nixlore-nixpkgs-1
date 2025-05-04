From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/codeowners-v2: only request if PR is still opened
Date: Sun, 04 May 2025 14:09:32 +0000
Message-ID: <403930.rc2072628079@nixpkgs.nixlore.dev>
In-Reply-To: <403930.rc2072615085@nixpkgs.nixlore.dev>
References: <403930@nixpkgs.nixlore.dev> <403930.rc2072615085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403930#discussion_r2072628079
X-GitHub-Login: wolfgangwalther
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

Ah, I see what you mean. I thought this happened when closing a PR while the job was still running - because errors happen quite frequently in that case.
