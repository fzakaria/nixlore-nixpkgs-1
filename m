From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflow/labels: fix scheduled runs
Date: Mon, 16 Jun 2025 15:00:37 +0000
Message-ID: <417250.rc2150238539@nixpkgs.nixlore.dev>
In-Reply-To: <417250.rc2150172587@nixpkgs.nixlore.dev>
References: <417250@nixpkgs.nixlore.dev> <417250.rc2150172587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417250#discussion_r2150238539
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -98,96 +99,105 @@ jobs:
> [...]
> +                  throw new Error(`Labeling PR #${pull_request.number} failed.`, { cause })
>                  }
> -              }))
> +              })))
> +              .filter(({ status }) => status == 'rejected')
> +              .map(({ reason }) => {
> +                core.setFailed(reason)
> +                core.error(reason.cause)

So the reason I didn't want to do this at first was because I thought "rendering the error myself" will lose some of the context the error has. But `core.setFailed` / the underlying `core.error`.. will do that anyway. So nothing to be lost here, the opposite in fact:

![2025-06-16T16:55:43,380287054+02:00](https://github.com/user-attachments/assets/979f77db-e615-4a67-8df8-697007b20eff)

(don't mind the duplicated error message for the `cause`, I've removed this by now - this seems to be a difference between my browser and node in how they render errors)
