From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gi-crystal: remove package
Date: Sat, 20 Apr 2024 21:34:41 +0000
Message-ID: <305484.c2067787452@nixpkgs.nixlore.dev>
In-Reply-To: <305484@nixpkgs.nixlore.dev>
References: <305484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305484#issuecomment-2067787452
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This situation with Crystal packages is actually the result of multiple factors, not just nix. The `lib` dir shouldn't need write access by design; shards should not manage build time dependencies by design, either.

I am actually surprised that, when you packaged `gi-crystal` in the first place (#243914), you didn't propose the changes to the upstream (or maybe you did?). Making gi-crystal a standalone build tool instead of a dependency managed by shards is so much better.

Having `buildGiCrystalApplication` is fine. I just thought adding a flag to `buildCrystalPackage` would be less work.
