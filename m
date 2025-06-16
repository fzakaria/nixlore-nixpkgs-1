From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflow/labels: fix scheduled runs
Date: Mon, 16 Jun 2025 14:48:12 +0000
Message-ID: <417250.rc2150201920@nixpkgs.nixlore.dev>
In-Reply-To: <417250.rc2150172587@nixpkgs.nixlore.dev>
References: <417250@nixpkgs.nixlore.dev> <417250.rc2150172587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417250#discussion_r2150201920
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

I think it would only work by concatenating the error messages manually... and then we'd most likely lose the stack trace. Which doesn't appear here for unknown reasons anyway. I *think* we would get it on other errors though...

.. maybe I can print the stacktrace manually as well. Lemme try...
