From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 4.12.0-3.24470.4 -> 4.13.0-3.24577.4
Date: Wed, 04 Dec 2024 15:17:37 +0000
Message-ID: <357963.c2517739982@nixpkgs.nixlore.dev>
In-Reply-To: <357963@nixpkgs.nixlore.dev>
References: <357963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357963#issuecomment-2517739982
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood hmm, I'm not sure if I did something wrong, but see deps.nix in 7863243a0cb59db5fc053716b9a01816fcf63f8c
looks like it now even includes deps from SDK 9.0 for some reason... 🤔 

Edit: ahh I think this is because `//` replaces keys, right? So we should add sdk_9 twice. First as the main SDK, second as the packages source.

Edit2: yeah, seems like it, see 9b58cf4d574192d5e205db3c98f6e1ce9d80c018
