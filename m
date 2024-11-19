From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zellij: 0.41.1 -> 0.41.2
Date: Tue, 19 Nov 2024 14:42:50 +0000
Message-ID: <357261.c2485909514@nixpkgs.nixlore.dev>
In-Reply-To: <357261@nixpkgs.nixlore.dev>
References: <357261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357261#issuecomment-2485909514
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think you can also just set `buildNoDefaultFeatures = true;` and then explicitly set the features we want with `buildFeatures = [ ... ];`.
> 
> I initially thought about doing this but then realized that it would force us to check whether upstream adds new default features. It would definitely be possible for us to forget to update `buildFeatures` accordingly. This is less likely to "silently fail" IMO.

Ah, that is fair... I was thinking pretty derivation instead of maintainability. Technically, with a replace-fail we'll be alerted if they have a breaking change with that modification. If we just ignore all defaults we need to maintain the list ourselves.
