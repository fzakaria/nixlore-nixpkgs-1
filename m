From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions-gui: init at 0.4.4
Date: Tue, 26 Mar 2024 22:01:52 +0000
Message-ID: <269518.c2021546732@nixpkgs.nixlore.dev>
In-Reply-To: <269518@nixpkgs.nixlore.dev>
References: <269518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269518#issuecomment-2021546732
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Anyways, I realize that because this is started as a systemd service, it has no idea about `$PATH` so it can't open apps without full paths to them, which is not the most convenient thing.
> 
> Try setting `environment.PATH = mkForce null;` in the service. It's NixOS that overrides it by default, user services usually inherit the environment.

I thought I found the right place where it's being handled
https://github.com/NixOS/nixpkgs/blob/ab14a429cb1a6cc7b7b843a8ad2661ad1570e57c/nixos/lib/systemd-lib.nix#L345-L359

But, it turns out this isn't really where the default path comes from. It does, if you don't override anything, but if you do `path = lib.mkForce []`, then because of the `mkIf` above, `environment` won't get set, which you'd thing is a good thing. However there's an actual default probably compiled into `systemd`, which is the same as this list, but can't be overridden. The same thing happens if I use `mkForce null` on `environment`.

I am not sure what to do next...
