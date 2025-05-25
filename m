From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Sun, 25 May 2025 07:43:10 +0000
Message-ID: <385143.c2907670163@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#issuecomment-2907670163
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The commit history in this PR needs some work.

I disagree: rebasing now would make life pointlessly hard for people who have already reviewed and only want to check the diff since their review. I'll just squash-and-merge when landing. See the rustc project guidelines for details on the rationale.

> The evaluation of a NixOS config is generally considered to be stateless, with the primary exception being the channels managed directly by the user / nix-channel. 

That's why the desyncs live in the `autoUpgrade` module, that is mainly designed to deal with channels and similar impurity. Desyncs don't add any more impurity than was already present in the autoUpgrade module: the desync state is recorded in automatically-managed files, just like the channel version is recorded in automatically-managed files.

> If the point is that there are packages that break so often that you'd like to have a desync ready for them perpetually, I think that's more of a sign that the package is not well-maintained and shouldn't be in nixpkgs than anything else.

That's exactly the point. I've had this exact issue with matrix-synapse, home-assistant and cups (due to proprietary drivers). I don't think we'd want to remove these 3 from nixpkgs.

> Furthermore, the complexity of this code is high.

That's definitely true, but it's also something pretty fundamental in how nixos works. If we were speaking of a module, or something less than 1% of the users would have enabled, I'd be aligned with you. But here we're speaking of the auto-uograde module, that's probably enabled on as many deployments as it's disabled on. I don't think having an alternative implementation of it would be a reasonable option, if only for discoverability reasons.
