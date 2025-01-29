From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: Fix build
Date: Wed, 29 Jan 2025 16:00:49 +0000
Message-ID: <377696.c2622052324@nixpkgs.nixlore.dev>
In-Reply-To: <377696@nixpkgs.nixlore.dev>
References: <377696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377696#issuecomment-2622052324
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> unwrapped clang shouldn't do stuff like adding architecture related args like wrapped one does, right? I wonder if this could also fix building on Darwin 

By architecture related args if you mean --target no that's staying, that's added by limine's build system but stuff like hardening flags would not be added.

I haven't tested but this could also remove the need for disabling zerocallusedregs (I think cc-wrapper adds that in?) but we might consider adding supported hardening flags manually since likely all of them will stop functioning with the unwrapped clang.
