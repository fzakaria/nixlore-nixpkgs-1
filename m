From: "pks-t" <pks-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: fix build without cava support
Date: Tue, 19 Mar 2024 15:39:32 +0000
Message-ID: <296865.c2007522466@nixpkgs.nixlore.dev>
In-Reply-To: <296865@nixpkgs.nixlore.dev>
References: <296865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296865#issuecomment-2007522466
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  This may be related to something else: wireplumber as waybar does compile when overriden with `wireplumberSupport = false`.

@foolnotion Curious. I didn't explicitly set the `wireplumberSupport` variable, so it should default to `true` and thus not compile on my machine, either. It does work for me though.

One thing I noticed is that Waybar explicitly checks for `wireplumber-0.4`, but Nix packages have v0.5. So that mismatch might explain why it fails for you. I don't quite get why it works on my machine though.

In any case, as you say, this looks like an unrelated issue to the one I fixed here. So we should likely move that discussion into a new issue or, even better, a new merge request that fixes it.
