From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix, evil-helix: use lambdas instead of `rec` attrs
Date: Mon, 09 Jun 2025 21:38:16 +0000
Message-ID: <413862.c2957097332@nixpkgs.nixlore.dev>
In-Reply-To: <413862@nixpkgs.nixlore.dev>
References: <413862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413862#issuecomment-2957097332
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if `version` was overridden, then wouldn't `src` need to be overridden as well since the hash would be different?

It should be done anyway, no matter `rec` or `finalAttrs:` was used, because string interpolation happens earlier than the recipe eval (also it's a lot messier to override src in a Rust package, cuz it's also used to vendor the crates)
