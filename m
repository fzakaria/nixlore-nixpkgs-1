From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.28 -> 0.4.32
Date: Mon, 01 Jul 2024 17:35:13 +0000
Message-ID: <318995.c2200688046@nixpkgs.nixlore.dev>
In-Reply-To: <318995@nixpkgs.nixlore.dev>
References: <318995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318995#issuecomment-2200688046
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a quick glance, I think jaxlib and tensorflow broke with this change: https://github.com/google/jax/commit/517e299a9d41acc13b41252e52c5884ea3d1cfab. I think this forces bazel to download a "hermetic" python which is basically some prebuilt binary of questionable origin. Looking at the build logs, it also chooses the python release "automatically" unless you export HERMETIC_PYTHON_VERSION. We want this feature off, random executables from the internet is not the kind of reproducibility Nixpkgs is after...

Tracking upstream: https://github.com/google/jax/issues/22216#issue-2384408107

@GaetanLepage can you try `fetchpatch { ...; revert = true; }`?
