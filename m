From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Agree on a name for hardware.graphics
Date: Thu, 04 Jul 2024 14:53:29 +0000
Message-ID: <323675.c2209174648@nixpkgs.nixlore.dev>
In-Reply-To: <323675@nixpkgs.nixlore.dev>
References: <323675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323675#issuecomment-2209174648
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We let loaders [s]can /usr[/lib], yes.

Since this was brought up, I'll mention https://github.com/NixOS/nixpkgs/pull/273389: here the goal was to allow one library (`libcuda.so` from `cuda_compat`) to load certain dependencies (`libnvrm*.so`) from the "system locations". I think this is fairly similar. The complication was that just the `libnvrm*.so` were incomplete and had transitive dependencies which in turn caused conflicts with the respective Nixpkgs* libraries (e.g. libstdc++) depending on the order of loading libraries and the driver into the process.
