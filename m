From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: put the linker for the target platform first
Date: Thu, 22 May 2025 20:38:37 +0000
Message-ID: <408710.c2902511036@nixpkgs.nixlore.dev>
In-Reply-To: <408710@nixpkgs.nixlore.dev>
References: <408710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408710#issuecomment-2902511036
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My hope is that we can just pass proper custom targets (and hopefully split out the `std` build) before we need to generalize this at all, since that would solve the problem at the root.

FWIW the other PR works because (a) `rustc` is a multi‐target compiler and (b) we exploit this fact to only build `std` for cross when the host platform matches the build platform (but target differs). So what it expresses is just: a static `std` is the same as a dynamic `std`, because pure‐Rust libraries don’t vary based on the static‐vs.‐dynamic nature of the platform. But this one is simpler in terms of logic, and I don’t think the extra `std` build should matter too much in practice, so I’m happy to go with it; I feel more confident about its applicability to these kinds of issues beyond the exact one I was trying to fix, anyway. Hopefully the hack doesn’t live too long!
