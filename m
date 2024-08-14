From: "radhus" <radhus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Wed, 14 Aug 2024 11:22:10 +0000
Message-ID: <324911.r2237867313@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#pullrequestreview-2237867313
X-GitHub-Login: radhus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great work! I'll try to dig out a test machine and see what I can get rid of in my own NixOS configs for Xen :smile: 

> > and everything works with the exception of the systemd unit `xendriverdomain.service` which was left there with a failed status (exited with `1`). This does not prevent me from creating and booting DomUs though.
> 
> I've gotten the exact same error, though I have no idea why. Running `xl devd` magically works, and in my testing, the systemd service never had logs to present; it only started, failed, and refused to elaborate.

See comment on the code - aren't you supposed to only run `xendriverdomain` in a domU that is a driver domain though, not on the dom0?
