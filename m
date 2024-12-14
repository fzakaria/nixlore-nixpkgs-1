From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/getty: only include if `config.console.enable == true`
Date: Sat, 14 Dec 2024 09:30:27 +0000
Message-ID: <363533.c2543023198@nixpkgs.nixlore.dev>
In-Reply-To: <363533@nixpkgs.nixlore.dev>
References: <363533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363533#issuecomment-2543023198
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd-vconsole-setup is not specific to (a)getty, so at least that part of `systemd.additionalUpstreamSystemUnits` needs to be under `console.nix`. 
I don't know about the other units, to be sure you should test if your patch doesn't break kmscon.
