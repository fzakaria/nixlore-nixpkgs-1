From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.5.6 -> 0.5.7
Date: Tue, 10 Dec 2024 06:43:28 +0000
Message-ID: <362808.c2530578484@nixpkgs.nixlore.dev>
In-Reply-To: <362808@nixpkgs.nixlore.dev>
References: <362808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362808#issuecomment-2530578484
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No need to target staging(-next) with such a low rebuild count.

Yes, in general, you are right. However, in this case:
- Previous updates to `uv` had been made to `staging[-next]`, so this one couldn't be done on `master` directly
- The reason for it is legit: changing `uv` affects `home-assistant` and its >1k test packages. I started moving `uv` update PRs to `staging` after recommendations by the `staging` team itself.
