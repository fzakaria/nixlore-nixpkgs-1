From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: add missing libstdc++
Date: Thu, 25 Jan 2024 18:14:06 +0000
Message-ID: <283798.c1910740334@nixpkgs.nixlore.dev>
In-Reply-To: <283798@nixpkgs.nixlore.dev>
References: <283798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283798#issuecomment-1910740334
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > platformio needs access to libstdc++
> 
> So why are we patching esphome and not platformio then?

Platformio itself doesn’t need the library, it’s the context (in this case the esphome payload) that requires it. Hence we add it here so esphome can actually build the payload without including libstdc++ in every pio install.
