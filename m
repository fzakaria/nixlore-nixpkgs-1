From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflow/labels: fix approved-by-maintainer label
Date: Tue, 17 Jun 2025 08:52:43 +0000
Message-ID: <417463.rc2151709124@nixpkgs.nixlore.dev>
In-Reply-To: <417463.rc2151644080@nixpkgs.nixlore.dev>
References: <417463@nixpkgs.nixlore.dev> <417463.rc2151644080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417463#discussion_r2151709124
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -105,6 +105,7 @@ jobs:
> 
>                    log('Last updated at', pull_request.updated_at)
>                    if (new Date(pull_request.updated_at) < cutoff) return done()
> +                  log('URL', pull_request.html_url)

> But, looking closer at your `log` function, race conditions are handled by prefixing all logs with `pull_request.number`.

Yes... that was my fix for not being able to group those logs nicely. The problem is that the `core` logging functions always print to stdout/stderr immediately, so all those logs *will* be interleaved. If it was possible to "collect" the logs for each PR and then print them as a group, that would be awesome.
