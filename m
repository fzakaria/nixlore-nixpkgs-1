From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcontrolcenter: init at 0.4.1
Date: Sat, 04 May 2024 18:07:33 +0000
Message-ID: <306216.c2094334009@nixpkgs.nixlore.dev>
In-Reply-To: <306216@nixpkgs.nixlore.dev>
References: <306216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306216#issuecomment-2094334009
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Discussions on matrix raised that maybe this .service file (and maybe the desktop file btw) should be proposed upstream. Maybe you can contribute a PR there with those files ?
> 
> Also, using pkgs.writeText instead of those echo would be a bit cleaner.

In an effort to learn more about nix, i tried doing just that; turns out getting the $out path for `mcontrolcenter` into `writeText` is either nearly or completely impossible, at which point you'd have to use `substituteInPlace` during `installPhase` anyways. Hence there is no reason why you shouldn't just take [the upstream dbus service config](https://github.com/dmitry-s93/MControlCenter/blob/main/src/helper/mcontrolcenter.helper.service) and fix that using `substituteInPlace` instead. I left code to do just that in my suggested changes in my review above.
