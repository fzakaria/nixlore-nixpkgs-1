From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Fri, 11 Apr 2025 10:40:55 +0000
Message-ID: <392710.c2796540534@nixpkgs.nixlore.dev>
In-Reply-To: <392710@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#issuecomment-2796540534
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[VectorChord 0.3.0](https://github.com/tensorchord/VectorChord/releases/tag/0.3.0) has been released, but there's a major blocker to updating. Many functions related to avx have been marked as safe in rust nightly, but are still unsafe on rust stable (even 1.86): https://github.com/rust-lang/stdarch/pull/1714
Example:
- Nightly: https://doc.rust-lang.org/nightly/core/arch/x86/fn._mm512_alignr_epi32.html
- Stable: https://doc.rust-lang.org/stable/core/arch/x86/fn._mm512_alignr_epi32.html

My guess is that this would land on 1.87, which will be released in the 15th of May, and likely take a few weeks to hit master.



For now I think I'll wait until Immich moves to vectorchord, and then if Rust 1.87 is still not available on master at that time I'll make a patch to add unsafe blocks around these calls to unsafe functions.

If anyone has a better idea, I'd appreciate some guidance.

Related upstream commit: https://github.com/tensorchord/VectorChord/commit/dc12d84d9f5d3598b4abe62f016de6493344c2a2
