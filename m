From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Mon, 05 Feb 2024 10:32:13 +0000
Message-ID: <285660.c1926671676@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#issuecomment-1926671676
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also think it is better to add the following to nixosModules

I don't know about that, if you can fix paths without creating a module it is better that way, that means it is going to work on platforms other than NixOS.

> ```bash
> sed -i 's#usr/lib/pentablet#var/lib/xppenconf#g' $out/bin/PenTablet    # Add
> ```

If you can change `/usr/lib/pentablet`to `/var/lib/pentablet` why not change it to `$out/pentablet/conf` then? I guess you can't substitute string for longer ones, would cause shifting in addresses or whatever you call it, but what if you can?... I'll check for possible solutions (probably not possible without much hassle, but I'll still investigate), if nothing works then `buildFHSEnv` would be the way to go
