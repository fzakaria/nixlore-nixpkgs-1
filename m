From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dbeaver-bin: install to `$out/opt`, wrap program, add `.desktop` file
Date: Fri, 17 May 2024 10:09:30 +0000
Message-ID: <312374.c2117217657@nixpkgs.nixlore.dev>
In-Reply-To: <312374@nixpkgs.nixlore.dev>
References: <312374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312374#issuecomment-2117217657
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, in the case of `--ignore-environment` it seems that the crash is due to your `DISPLAY` and/or `WAYLAND_DISPLAY` env vars being nuked, so DBeaver actually has no way of rendering its UI. The weird thing is that is picks up your `_JAVA_OPTIONS` which it definitely shouldn't.

For the rest, I think the cleanest way would be via a nixos test, these spin up a barebones VM with just the stuff you specify in it. You can see a relatively simple example in `nixos/tests/plasma6.nix`, which just starts a couple of Plasma apps and sees if they actually run and display the expected text.
