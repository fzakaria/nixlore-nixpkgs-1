From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zip: fix build with GCC 14
Date: Mon, 25 Nov 2024 15:02:42 +0000
Message-ID: <359020.c2498264653@nixpkgs.nixlore.dev>
In-Reply-To: <359020@nixpkgs.nixlore.dev>
References: <359020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359020#issuecomment-2498264653
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’d actually like to merge this pretty promptly as I’ve had a few things blocked on OpenJDK builds. But it’s kind of awful that we’re just downgrading the compilation to sweep some UB further under the rug – can you add a comment that `-O3` exposes undefined behaviour with GCC 14, that it manifested in a broken `openjdk8` build, and a TODO to at least pretend that someone will investigate this properly one day? Because it’s always possible that GCC 15 starts exposing it at `-O2`…
