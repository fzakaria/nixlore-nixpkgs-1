From: "queezle42" <queezle42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Mon, 20 May 2024 23:00:54 +0000
Message-ID: <308097.c2121357587@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2121357587
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> WaylandError(Connection(NoWaylandLib))

That error is `winit` trying to `dlopen` the `wayland` library, which is a packaging problem and not an upstream bug.

Relevant winit documentation:
https://rust-windowing.github.io/winit/winit/platform/wayland/index.html

Here is a winit issue describing the same problem on NixOS: https://github.com/rust-windowing/winit/issues/3244
