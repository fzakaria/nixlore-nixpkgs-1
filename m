From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot add lines manually to `/etc/lvm/lvm.conf`
Date: Mon, 09 Sep 2024 15:58:33 +0000
Message-ID: <340752.c2338498831@nixpkgs.nixlore.dev>
In-Reply-To: <340752@nixpkgs.nixlore.dev>
References: <340752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340752#issuecomment-2338498831
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, one could alter that file by using `lib.mkForce` to override the `environment.etc."lvm/lvm.conf".text` option. Adding an `extraConfig` option to the module is far more elegant though. (bonus points if it's a proper settings generator as defined by [RFC 0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md))
