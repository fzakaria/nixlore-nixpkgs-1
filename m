From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gi-crystal: remove package
Date: Sun, 21 Apr 2024 07:37:27 +0000
Message-ID: <305484.c2067942848@nixpkgs.nixlore.dev>
In-Reply-To: <305484@nixpkgs.nixlore.dev>
References: <305484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305484#issuecomment-2067942848
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think having gi-crystal in nixpkgs is a bad idea because this thing not backwards compatible. Means gi-crystal 0.23.0 may not work if the package expects gi-crystal 0.22.0.

Another reason is that it is now a patched gi-crystal with changed logic. We have a problem: we need to support our patches, which Hugo won't support.

If Hugo decides to generate bindings outside of the lib/ folder, we'll be fine with it. But we shouldn't apply these hard patches, our goal in my opinion is just to pack it.

I don't want to add another flag to `buildCrystalPackage` just because it will take a long time waiting for someone to review and merge it. I want to fix all packages related to this issue as quickly as possible because the release of NixOS 24.05 Uakari is approaching.
