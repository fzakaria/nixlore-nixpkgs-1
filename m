From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/pr: don't run Reviewers/request when the PR is a draft
Date: Sun, 06 Jul 2025 14:14:32 +0000
Message-ID: <422941.rc2188337019@nixpkgs.nixlore.dev>
In-Reply-To: <422941.patch.e60adea48ceb@nixpkgs.nixlore.dev>
References: <422941@nixpkgs.nixlore.dev> <422941.patch.e60adea48ceb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422941#discussion_r2188337019
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
> @@ -112,6 +112,8 @@ jobs:
>      name: Reviewers
>      needs: [prepare, eval]
>      if: |
> +      !github.event.pull_request.draft &&
> +      !github.event.pull_request_target.draft &&

There is no such thing as an `event.pull_request_target`. Both these events use the same `pull_request` event, see here: https://docs.github.com/en/webhooks/webhook-events-and-payloads#pull_request
