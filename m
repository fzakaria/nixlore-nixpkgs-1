From: "magistau" <magistau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srcOnly: make the `-source` suffix optional
Date: Thu, 05 Sep 2024 04:47:43 +0000
Message-ID: <333900.c2330588871@nixpkgs.nixlore.dev>
In-Reply-To: <333900@nixpkgs.nixlore.dev>
References: <333900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333900#issuecomment-2330588871
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I found it weird as well, although it does solve my issues. As I see it, it tries to do two different things:
1. Extract the source of a certain derivation
2. Trivially build a source by fetching, unpacking and applying patches, but not actually building anything

The first one is the reason of the drvAttrs magic, not running install hooks (the original hooks are not fit for the new installPhase) and dropping most attrs.

Should I do a heavier refactoring?
