From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpsl: don't depend on python when we cross compile
Date: Wed, 25 Sep 2024 11:05:49 +0000
Message-ID: <344211.r2327927715@nixpkgs.nixlore.dev>
In-Reply-To: <344211@nixpkgs.nixlore.dev>
References: <344211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344211#pullrequestreview-2327927715
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This won't work, because Python's meta.platforms lists platforms Python can be built for, but it can't encode that it can't be _cross compiled_ to those platforms.  For example, Python supports being built natively on NetBSD, but not being cross compiled to it.  We need a separate list of which platforms Python supports being cross compiled to.
