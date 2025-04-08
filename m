From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk-setup-hook: shutdown build server in postPhases
Date: Tue, 08 Apr 2025 17:47:19 +0000
Message-ID: <397133.c2787221396@nixpkgs.nixlore.dev>
In-Reply-To: <397133@nixpkgs.nixlore.dev>
References: <397133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397133#issuecomment-2787221396
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mean it builds a bunch of separate msbuild projects, but it's all in `buildPhase` of one derivation.

Oh I see, I guess that's the 0.1% case that does benefit from that. Perhaps we could add a bailout flag for it and then have only the VMR kill the server in `postBuild` (or even in its own `buildPhase`)?
