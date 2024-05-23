From: "jcfj" <jcfj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timezone: stop using mode direct-symlink for linking localtime
Date: Thu, 23 May 2024 00:20:36 +0000
Message-ID: <284641.c2125979895@nixpkgs.nixlore.dev>
In-Reply-To: <284641@nixpkgs.nixlore.dev>
References: <284641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284641#issuecomment-2125979895
X-GitHub-Login: jcfj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a workaround?

Setting `environment.etc.localtime = lib.mkForce { source = "${pkgs.tzdata}/share/zoneinfo/${config.time.timeZone}"; };` works for that build failure, but I'm not sure the resulting system is usable.
