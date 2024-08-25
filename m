From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Type checking is broken when using `oneOf`
Date: Sun, 25 Aug 2024 06:52:29 +0000
Message-ID: <337108.c2308680328@nixpkgs.nixlore.dev>
In-Reply-To: <337108@nixpkgs.nixlore.dev>
References: <337108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337108#issuecomment-2308680328
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an issue with the submodules `check` function.

As the first `check` succeeds, the second never gets called.

A "deep checking" `check` function would probably blow up evaluation time for a barely used edgecase.

Feel free to overwrite the `check` for each member of the union, to allow for proper type selection.
