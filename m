From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/backport: cancel concurrent runs
Date: Mon, 09 Jun 2025 11:00:01 +0000
Message-ID: <414800.rc2135516893@nixpkgs.nixlore.dev>
In-Reply-To: <414800.patch.6276e0953073@nixpkgs.nixlore.dev>
References: <414800@nixpkgs.nixlore.dev> <414800.patch.6276e0953073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414800#discussion_r2135516893
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
> @@ -9,6 +9,10 @@ on:
>    pull_request_target:
>      types: [closed, labeled]
>  
> +concurrency:
> +  group: ${{ github.workflow }}-${{ github.event_name }}-${{ github.head_ref || github.run_id }}

In https://github.com/NixOS/nixpkgs/pull/415006/files#diff-1b2ad8b0da1ad4fac7eb4ef8cdeed82b48d00a80eb531a6f31db11f73182f491R13 you had:

```suggestion
  group: ${{ github.workflow }}-${{ github.event_name }}-${{ github.head_ref }}
```

Which seems fine given this is only triggered by `pull_request_target` events, so `head_ref` should be defined.
