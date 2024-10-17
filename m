From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gotenberg fails because LibreOffice tries to write temp file to /
Date: Thu, 17 Oct 2024 02:39:19 +0000
Message-ID: <349123.c2418371483@nixpkgs.nixlore.dev>
In-Reply-To: <349123@nixpkgs.nixlore.dev>
References: <349123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349123#issuecomment-2418371483
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anything that we add, no matter if it's used or not, is downloaded by every consumer of nixpkgs.

I agree on the general idea of keeping downloads small, but the size is negligible versus the positive impact of automatic testing.

A gzip'd empty `.xls` is 1 KB.
That's about as much as the systemd hardening flags in this module, and 4x less than the module's option definitions.

The time saved across users from automatic testing has a huge impact in turn.

That said, we can also `fetchurl` it if we prefer that, e.g. sticking it here as an attachment into a Github comment.
