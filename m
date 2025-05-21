From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/i18n: LANGUAGE is not processed properly
Date: Wed, 21 May 2025 09:49:18 +0000
Message-ID: <409306.c2897320512@nixpkgs.nixlore.dev>
In-Reply-To: <409306@nixpkgs.nixlore.dev>
References: <409306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409306#issuecomment-2897320512
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> According to [this](https://www.gnu.org/software/gettext/manual/html_node/Charset-conversion.html), it would seem this has to match with the charset of the LC_CTYPE of the locale in question.

And in our case we don't have `LC_CTYPE` set by default to anything, so I'm not sure where to take this. Feel free @0n-s to try to fix this and add a test for this, and cc me for a review - it shouldn't too hard for you to figure this out if you understand gettext's logic so well - you'd have to only add a few lines in that `lib.pipe` list of functions.

> 2025-04-23 ([#390768](https://github.com/NixOS/nixpkgs/issues/390768)). But since the breaking change affected a newly-added option I think it was acceptable.

I agree. Let's give @0n-s a day or so to try to figure this out? If not, we can disallow setting `i18n.extraLocaleSettings.LANGUAGE‌`, with a message telling the user to use `env.LANGUAGE` instead.
