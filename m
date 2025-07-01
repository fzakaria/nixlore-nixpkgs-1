From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.ruamel-yaml: some improvements
Date: Tue, 01 Jul 2025 20:05:38 +0000
Message-ID: <421313.c3025349157@nixpkgs.nixlore.dev>
In-Reply-To: <421313@nixpkgs.nixlore.dev>
References: <421313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421313#issuecomment-3025349157
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why custom override if you have a working overrideAttrs?

There's an expectation that fetchers can also be `.override`d: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20src.override&type=code

I don't disagree that `overrideAttrs` is clearly the right pattern, but `.override` is too widely used to just drop it. It's used at least two times in files touched by this PR, and god knows how many other things I'd have to touch if I made that change. https://github.com/NixOS/nixpkgs/commit/ac1bc1bf91254dc9a1e01e6c1221cbb75dee9338 was already scope creep IMO, I really don't want to make *further* major changes. This was supposed to be a simple cleanup and adoption, with a single *minor* change to `fetchhg`!

EDIT: Just remembered that `fetchhg` *wasn't* originally `.override`able. I'm actually okay with not adding `makeOverride` then and just making further modifications to the couple of downstream uses touched by this PR.

EDIT 2: It's actually even simpler than I realized, since I smartly split out that one version. Done!
