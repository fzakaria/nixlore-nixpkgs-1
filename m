From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/labels: manage approval labels
Date: Tue, 10 Jun 2025 13:14:55 +0000
Message-ID: <415259.rc2137876386@nixpkgs.nixlore.dev>
In-Reply-To: <415259.patch.a34a22d8b952@nixpkgs.nixlore.dev>
References: <415259@nixpkgs.nixlore.dev> <415259.patch.a34a22d8b952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415259#discussion_r2137876386
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/dismissed-review.yml b/.github/workflows/dismissed-review.yml
> @@ -0,0 +1,55 @@
> [...]
> +on:
> +  workflow_run:
> +    workflows:
> +      - Review dismissed
> +    types: [completed]
> +
> +concurrency:
> +  group: ${{ github.workflow }}-${{ github.event_name }}-${{ github.head_ref }}

I'm having trouble visualizing what this string is. I note that a lot of other ones do `github.headref || github.run_id` -- what makes them do that? Why would the `||` ever trigger?
