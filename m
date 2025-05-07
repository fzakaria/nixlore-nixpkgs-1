From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ryubing: 1.2.86 -> 1.3.1
Date: Wed, 07 May 2025 07:11:14 +0000
Message-ID: <404103.c2857375042@nixpkgs.nixlore.dev>
In-Reply-To: <404103@nixpkgs.nixlore.dev>
References: <404103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404103#issuecomment-2857375042
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WheelsForReals
> Looks good to me, though the GitLab API is paginated so there is a very small chance the first page could be nothing but Canary builds in the future if there is a long stretch of time without a stable release. Probably not worth worrying about but I'll let the maintainers chime in.

What we probably can do is use the search query param of gitlab tags api (https://docs.gitlab.co.jp/ee/api/tags.html), but it would require two API calls:
1. Does a new version with the same major version exist: `search=^<current_major_version>`
2. If not, check if a new major version exists: `search=^<current_major_version>+1`

What do you think? Otherwise I can use the max page size, which I think is 100.
