From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS Integration tests: Re-enable for macOS
Date: Fri, 24 May 2024 08:10:45 +0000
Message-ID: <303597.c2128872297@nixpkgs.nixlore.dev>
In-Reply-To: <303597@nixpkgs.nixlore.dev>
References: <303597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303597#issuecomment-2128872297
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> no machines tagged apple-virt and not planned

Are those virtual machines? Otherwise you could just add the feature to their configs (if Nix doesn't [autodetect](https://nixos.org/manual/nix/stable/release-notes/rl-2.19.html?highlight=apple-virt#release-219-2023-11-17) it) and the remote builder settings. If it's only those 6, it adds almost no extra load, but does test that the framework works to a basic level. It'd be nice to also run the test driver tests on macOS on Hydra.

If they're VMs, restricting `hydraPlatforms` is an ok workaround.
