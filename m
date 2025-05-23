From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs eval time is increasing too fast
Date: Fri, 23 May 2025 13:13:56 +0000
Message-ID: <320528.c2904385122@nixpkgs.nixlore.dev>
In-Reply-To: <320528@nixpkgs.nixlore.dev>
References: <320528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320528#issuecomment-2904385122
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's hard to make sense of the output currently

Even so, fascinating, like this `concatList` takes 1/5 of the whole eval time for me: https://github.com/NixOS/nixpkgs/blob/2795c506fe8fb7b03c36ccb51f75b6df0ab2553f/nixos/modules/system/boot/systemd.nix#L533 I hope what was processed here is re-used later.

Another 1/5 is /etc, another 1/5 is activation, 3/10 are the specializations.

EDIT: In love with this extra knowledge.
