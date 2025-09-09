From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: systemd hardening in NixOS
Date: Tue, 09 Sep 2025 01:18:39 +0000
Message-ID: <377827.c3268529381@nixpkgs.nixlore.dev>
In-Reply-To: <377827@nixpkgs.nixlore.dev>
References: <377827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377827#issuecomment-3268529381
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if the modular settings are a good idea. Most of the options will only be abstracting over 2-3 settings, and it adds a layer of indirection when someone is trying to understand / override the nix module.
For example, a service might enable `isolateUsers` which turns on `PrivateUsers`, which unknowingly clashes with `AmbientCapabilities`. If this is behind a Nix-specific option it's harder to diagnose the issue.

I do like the idea of having a per-service option to enable all hardening options, to convert the hardening options to opt-out.
And it does makes sense to list these "common setting combinations" somewhere in a Markdown file for contributors to grab from.
