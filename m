From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: fix `hasNoMaintainers` for missing `maintainers` attr
Date: Wed, 20 Nov 2024 21:48:23 +0000
Message-ID: <357674.r2449767024@nixpkgs.nixlore.dev>
In-Reply-To: <357674@nixpkgs.nixlore.dev>
References: <357674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357674#pullrequestreview-2449767024
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SGTM in principle. I assume `length (attrs.meta.maintainers or [ ]) == 0` is probably bad for eval perf or something.

This will pick up things like the majority of trivial builders etc. that have no `meta`, I don’t know if that’s a concern. It might even complain about fetchers? That might be why it’s like that currently.
