From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: check validity of config file
Date: Mon, 04 Mar 2024 12:57:48 +0000
Message-ID: <287299.c1976527093@nixpkgs.nixlore.dev>
In-Reply-To: <287299@nixpkgs.nixlore.dev>
References: <287299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287299#issuecomment-1976527093
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This validity checking fails when setting `services.unbound.settings.remote-control.control-enable = true`, as `unbound-checkconf` ends up checking if the certificates exist in `/build/state/`: https://github.com/NLnetLabs/unbound/blob/be626f7c5330dc414a582a04b537ea79d5c452fb/smallapp/unbound-checkconf.c#L910-L922

Related: #293001.
