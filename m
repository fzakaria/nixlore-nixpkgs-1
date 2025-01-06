From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfm: use upstream patch, use `finalAttrs` pattern and remove `with lib;`
Date: Mon, 06 Jan 2025 21:26:47 +0000
Message-ID: <371519.c2573955765@nixpkgs.nixlore.dev>
In-Reply-To: <371519@nixpkgs.nixlore.dev>
References: <371519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371519#issuecomment-2573955765
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW as the person who did the GCC bump, I pretty strongly disagree with @jtojnar about this – I much prefer patching to disabling warning flags. Patches ideally become obsolete and get removed when they fail to apply, but disabling these errors both hides real problems in code and pretty much ensures that nobody will check whether they’ve become unnecessary for a long time. Those kinds of workarounds usually cause more pain down the line.

`fetchpatch` is nicer than vendoring if we have stable URLs, though. Applying the upstream fix from https://github.com/lxde/libfm/commit/fbcd183335729fa3e8dd6a837c13a23ff3271000 would be ideal.
