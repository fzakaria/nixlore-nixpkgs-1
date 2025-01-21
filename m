From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speechd: 0.11.5 -> 0.12.1
Date: Tue, 21 Jan 2025 09:48:42 +0000
Message-ID: <375043.c2604198043@nixpkgs.nixlore.dev>
In-Reply-To: <375043@nixpkgs.nixlore.dev>
References: <375043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375043#issuecomment-2604198043
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar: I tested the socket activation on Linux, which seems to work now (I had to add the configure flag `--with-systemduserunitdir=${placeholder "out"}/lib/systemd/user`).

I also made the svox/pico-related  `postPatch` conditional on `withPico` to avoid the `svox` dependency when building `speechd-minimal`.
