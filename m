From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m4ri: do not autodetect some SIMD cpuflags
Date: Mon, 13 Jan 2025 14:05:14 +0000
Message-ID: <373455.c2587194977@nixpkgs.nixlore.dev>
In-Reply-To: <373455@nixpkgs.nixlore.dev>
References: <373455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373455#issuecomment-2587194977
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not yet ready for review because of the ABM/BMI1/BMI2 flags. I think we should disable them unconditionally since we don't have flags for them in `stdenv.hostSupport`.

Edit: Actually, these flags get added to CPUEXT_FLAGS (and not SIMD_FLAGS), which isn't used anywhere as far as I can tell, so not disabling them should be fine.
