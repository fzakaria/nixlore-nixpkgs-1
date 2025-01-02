From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voicevox: 0.20.0 -> 0.22.3; voicevox-engine: 0.20.0 -> 0.22.2; voicevox-core: 0.15.4 -> 0.15.7
Date: Thu, 02 Jan 2025 10:04:23 +0000
Message-ID: <367083.c2567527548@nixpkgs.nixlore.dev>
In-Reply-To: <367083@nixpkgs.nixlore.dev>
References: <367083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367083#issuecomment-2567527548
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/NixOS/nixpkgs/issues/356030, `tensorflow-bin` (>2.16) is no longer supported for x86_64-darwin, so in turn `nanobind`, `soxr` and finally `voicevox-engine` fail to build. I think it might be best to drop x86_64-darwin support until a decision is made to either drop or pin `tensorflow-bin`.

That said, `nanobind` also fails on aarch64-darwin, but the issue is not clear for me as its tests [apparently pass](https://github.com/eljamm/nix-rust-debug-info/actions/runs/12580439033/job/35062337279#step:5:969).
