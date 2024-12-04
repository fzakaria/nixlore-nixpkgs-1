From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-nix: Generated file not formatted
Date: Wed, 04 Dec 2024 19:22:38 +0000
Message-ID: <358025.c2518366128@nixpkgs.nixlore.dev>
In-Reply-To: <358025@nixpkgs.nixlore.dev>
References: <358025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358025#issuecomment-2518366128
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't think it should be necessary to have a backwards-compatible updater though? Does the updater even get used out-of-tree?
> 
> This is what I was mostly worried about. I've definitely broken people's out-of-tree stuff before with changes to nuget-to-nix, and there have been issues here and there about it.

Perhaps `nuget-to-nix` can stick around as a deprecated tool and a new `nuget-to-json` can be introduced to replace it?

I assume most of the implementation could be shared or reused, but having the new tool use a different name might make deprecation and migration easier?

---

I guess this still has potential for breaking changes for out-of-tree users of `buildDotnetModule`, since `passthru.fetch-deps` could have an unexpected change in behaviour if it switches from using `nuget-to-nix` to `nuget-to-json`...

Maybe `fetch-deps` could also decide which to use based on file extension, at least for some transition period?
