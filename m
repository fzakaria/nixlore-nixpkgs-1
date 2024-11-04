From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd: Consolidate the wantedBy of user and system units behind a autoStart boolean option
Date: Mon, 04 Nov 2024 04:38:42 +0000
Message-ID: <353371.c2453814548@nixpkgs.nixlore.dev>
In-Reply-To: <353371@nixpkgs.nixlore.dev>
References: <353371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353371#issuecomment-2453814548
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm generally against this. First of all, the point about `mkForce` not being user friendly doesn't make sense given that you will still have to `autoStart = mkForce false` to override the module. But also, I don't think it's good to obfuscate something as simple as `wantedBy = [ "multi-user.target" ];` behind an abstraction. It just leads to people not actually understanding what they're seeing and creating more confusion, when the alternative is not an obstruction to anything. Finally, this is a far too unimportant change to be doing tree-wide find-and-replaces on. Every time we do these, something ends up being replaced that shouldn't have been because it's difficult to comprehensively review.

So I disagree with this PR on its premise, on its consequences, and on its method.
