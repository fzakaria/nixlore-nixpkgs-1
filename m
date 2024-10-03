From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wire-desktop: do not force wayland platform in gappsWrapperArgs
Date: Thu, 03 Oct 2024 16:16:48 +0000
Message-ID: <346189.c2391818369@nixpkgs.nixlore.dev>
In-Reply-To: <346189@nixpkgs.nixlore.dev>
References: <346189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346189#issuecomment-2391818369
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `--ozone-platform=wayland` is there intentionally so only the change to shell wrapper should remain.

Ideally, `makeBinaryWrapper` would fail loudly when passed a shell code to `--add-flags` but it cannot really know if we want to pass a shell code to it. So the only option I see to fix this wart is deprecating `--add-flags` and introducing two separate `--add-raw-flags` and `--add-quoted-flags`, where `makeBinaryWrapper` would fail with the former.
