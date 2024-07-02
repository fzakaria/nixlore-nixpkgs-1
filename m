From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: add snapper opts
Date: Tue, 02 Jul 2024 08:49:02 +0000
Message-ID: <321237.c2202357841@nixpkgs.nixlore.dev>
In-Reply-To: <321237@nixpkgs.nixlore.dev>
References: <321237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321237#issuecomment-2202357841
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Agree on that, but the config file require quotes on numbers

It doesn't, they just quote the example values in the documentation. (Even if they did, we should still allow numeric values and convert them in `mkValue` for convenience.)

> How is it a breaking change ?

By introducing a type check, you are restricting the set of possible allowed values. So if somebody has for example `TIMELINE_LIMIT_HOURLY = 5;` in their config this used to work but won't anymore.
