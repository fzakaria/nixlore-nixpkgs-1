From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {overlayed,veloren,weylus,rustdesk-server,xplorer,doctave}: don't vendor Cargo.lock
Date: Thu, 15 May 2025 06:05:31 +0000
Message-ID: <407192.c2882666181@nixpkgs.nixlore.dev>
In-Reply-To: <407192@nixpkgs.nixlore.dev>
References: <407192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407192#issuecomment-2882666181
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can remove vendored Cargo.lock files that were only added because only importCargoLock used to support git dependencies.

I think you're assumption is incorrect for veloren: if you diff the Cargo.lock you'll see it's not identical to the one upstream. I remember I had to bump some dependencies to fix the build.

Anyway, it looks like upstream has finally fixed the issue with repr_simd. I'll try to update the package when I have some spare time.
