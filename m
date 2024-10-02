From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: rewrite assert statements with debug info
Date: Wed, 02 Oct 2024 16:08:05 +0000
Message-ID: <345948.c2389060636@nixpkgs.nixlore.dev>
In-Reply-To: <345948@nixpkgs.nixlore.dev>
References: <345948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345948#issuecomment-2389060636
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



> writing a linter

I was thinking off-the-shelf so we might get a few other useful rules as well. It seems like something an existing linter could already detect for us.

> pytest assertion rewriting isn't really designed to be reused outside of pytest.

Should we integrate more of pytest then? Does our framework have to be as custom as it is?

The main reason why it is this way, is that it was a more or less 1:1 translation from custom Perl code to custom Python code at a time when the set of tests was already huge. Anything that wasn't like a 1:1 translation was just not an option then, but we could consider migrating to a more standard style of Python-based testing now.
