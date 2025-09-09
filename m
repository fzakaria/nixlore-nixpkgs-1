From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: systemd hardening in NixOS
Date: Tue, 09 Sep 2025 07:21:52 +0000
Message-ID: <377827.c3269271500@nixpkgs.nixlore.dev>
In-Reply-To: <377827@nixpkgs.nixlore.dev>
References: <377827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377827#issuecomment-3269271500
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For example, a service might enable `isolateUsers` which turns on `PrivateUsers`, which unknowingly clashes with `AmbientCapabilities`. If this is behind a Nix-specific option it's harder to diagnose the issue.

I somewhat disagree here. `isolateUsers` wouldn't be a thing (because that would be inverted). But also, having presets in nix, we could write proper asserts to catch these logic flaws in eval, which would improve the current workflow.
