From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib3mf: 2.2.0 -> 2.3.2; openscad: unpin cgal_4; fix darwin
Date: Tue, 31 Dec 2024 10:14:07 +0000
Message-ID: <369588.c2566314593@nixpkgs.nixlore.dev>
In-Reply-To: <369588@nixpkgs.nixlore.dev>
References: <369588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369588#issuecomment-2566314593
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I use `nix-darwin`, where `sandbox = false` is the default behavior. Just wanted to understand the reasons if I'm to change my nix config.

neither sandbox option will work in all cases, unfortunately. I use `sandbox = relaxed` or `sandbox = true` until there is a build which breaks via an abort. disable sandbox, rebuild, then re-enable sandbox. from the macOS matrix channel I think it is mixed what people use. the darwin community builder uses `sandbox = relaxed`. As for doing PRs, this is the 2nd one  in the past 7 days where a build broke due to `sandbox = false`. the other was running some zsh script and sourcing the host `/etc/zshrc` causing the build to break.
