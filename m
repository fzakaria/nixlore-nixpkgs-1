From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate fetchgit `rev = "refs/tags/..."` to `tag`
Date: Wed, 25 Dec 2024 22:05:41 +0000
Message-ID: <368177.c2562009426@nixpkgs.nixlore.dev>
In-Reply-To: <368177@nixpkgs.nixlore.dev>
References: <368177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368177#issuecomment-2562009426
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would a migration to something like `changelog = if finalAttrs.src?tag then ... else null;` make sense

I don't think so. That strikes me as overly defensive and over the top.

I'd advocate to just use the same value that is put in `tag`. Either duplicate the code (YAGNI), make a let-binding or introduce a new mkDerivation arg and reference it via `finalAttrs`. (I personally am not convinced about making finalAttrs bear any significant load.)
