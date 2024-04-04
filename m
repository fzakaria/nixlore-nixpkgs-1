From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules: make `apply` mergeable
Date: Thu, 04 Apr 2024 09:40:27 +0000
Message-ID: <301472.c2036693098@nixpkgs.nixlore.dev>
In-Reply-To: <301472@nixpkgs.nixlore.dev>
References: <301472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301472#issuecomment-2036693098
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @roberth you said "That doesn’t mean that we shouldn’t have it. In fact by having them, we have a good place to document why they are the way they are, and that they’re a last resort."

That was in reference to types `endo` and `overlay`, with checks that require either all definitions to have distinct `mkOrder` numbers. (Noting that a definition like `mkMerge ([ a b ] ++ optionals c [ d ])` is a single definition and doesn't need `mkOrder`.)

In `apply`, we don't have the luxury of `mkOrder`, and while that could be added, I doubt that we should. Adding an explicit option to perform the postprocessing has the benefit that it's documented; more discoverable. It also doesn't hurt performance.
