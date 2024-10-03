From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_testing: enable Rust by default if available
Date: Thu, 03 Oct 2024 12:34:34 +0000
Message-ID: <345980.c2391307174@nixpkgs.nixlore.dev>
In-Reply-To: <345980@nixpkgs.nixlore.dev>
References: <345980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345980#issuecomment-2391307174
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we just enable it on aarch64 and x86_64? I'm not sure if it even supports other arches rn/if we can easily test other arches.

Generally we don't limit functionality for other architectures just because we can't test it — I'm not aware of any other architecture-specific issues, so I think this should be enabled in all cases where we have a Rust compiler available, assuming we can cross compile kernels for a couple of other architectures.  (See gstreamer for an example of how to do this check.)  Otherwise, other architectures lag behind, and things fail on them for confusing and unnecessary reasons due to this sort of divergence.
