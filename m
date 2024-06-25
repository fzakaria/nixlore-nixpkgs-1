From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coq-modules: avoid top-level `with ...;` expressions
Date: Tue, 25 Jun 2024 16:13:39 +0000
Message-ID: <299010.c2189377995@nixpkgs.nixlore.dev>
In-Reply-To: <299010@nixpkgs.nixlore.dev>
References: <299010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299010#issuecomment-2189377995
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably a good idea to explicitly use `lib.maintainers` and so on, unless we need them multiple times and frequently. Only in those cases, I'd use `inherit`.

I took a closer, hand-crafted look at these patches and updated them to use `lib.` where that was needed, instead of using `inherit (lib) ...`. The result looks OK to my eyes. 

Several of the packages asked for `recurseIntoAttrs` to be injected, but didn't actually use it. I removed those.

I didn't style the code at all beyond what was necessary.
