From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.hikari: fix build
Date: Fri, 15 Nov 2024 15:40:40 +0000
Message-ID: <355886.c2479250163@nixpkgs.nixlore.dev>
In-Reply-To: <355886@nixpkgs.nixlore.dev>
References: <355886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355886#issuecomment-2479250163
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This occurs because our pytest-asyncio is outdated. asyncio_default_fixture_loop_scope was [introduced in 0.24](https://github.com/pytest-dev/pytest-asyncio/issues/924), but we are on 0.23.6.

I think the proper fix is to update that package instead. Thoughts?
