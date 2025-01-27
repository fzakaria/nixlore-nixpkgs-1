From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/{wg-quick,wireguard}: add AmneziaWG support
Date: Mon, 27 Jan 2025 02:19:19 +0000
Message-ID: <341663.c2614734859@nixpkgs.nixlore.dev>
In-Reply-To: <341663@nixpkgs.nixlore.dev>
References: <341663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341663#issuecomment-2614734859
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azahi That's a good catch. I think it should be an assertion in `wireguard-networkd.nix` that `type == "wireguard"`, so that it will apply automatically if there are yet more Wireguard substitutes.

@averyanalex Did you consider adding a `package` option? I think that would be more flexible than `type`. I didn't see anything obvious that requires conditional logic on `type`. And arguably, if something did require it, that would be a good case for making a separate NixOS module and not piggy-backing on `networking.wireguard`.
