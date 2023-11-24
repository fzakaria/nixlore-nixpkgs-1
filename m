From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 1.2.2 -> 1.3.0
Date: Fri, 24 Nov 2023 11:20:36 +0000
Message-ID: <269392.c1825528240@nixpkgs.nixlore.dev>
In-Reply-To: <269392@nixpkgs.nixlore.dev>
References: <269392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269392#issuecomment-1825528240
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the logs:
x86-64 https://logs.ofborg.org/?attempt_id=8a8935ad-e7bc-479b-92a3-96b6374d68ef&key=nixos%2Fnixpkgs.269392
aarch64: https://logs.ofborg.org/?attempt_id=e05b1d2e-a509-4113-8ef0-49e37e56f9bb&key=nixos%2Fnixpkgs.269392

aarch64 failed due to timeout after 1h building ghc; I'm not quite sure why it even decided to build ghc in the first place as it doesn't seem to depend on libbpf...Nor why nixosTests.bpf depends on ghc (nix why-depends says there's no dependency on this branch at least)...
x86-64 apparently also failed, but I'm less clear on why exactly -- some python dependency to the test framework failed to build? So that looks like a temporary failure in staging more than anything else.

I'll have a fresh look tomorrow anyway
