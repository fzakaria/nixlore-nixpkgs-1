From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflow/labels: fix approved-by-maintainer label
Date: Tue, 17 Jun 2025 08:35:54 +0000
Message-ID: <417463.rc2151673055@nixpkgs.nixlore.dev>
In-Reply-To: <417463.rc2151644080@nixpkgs.nixlore.dev>
References: <417463@nixpkgs.nixlore.dev> <417463.rc2151644080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417463#discussion_r2151673055
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -105,6 +105,7 @@ jobs:
> 
>                    log('Last updated at', pull_request.updated_at)
>                    if (new Date(pull_request.updated_at) < cutoff) return done()
> +                  log('URL', pull_request.html_url)

Unrelated: what's the thought process behind _always_ printing the "updated at" date, but only printing the URL for _matching_ PRs?
