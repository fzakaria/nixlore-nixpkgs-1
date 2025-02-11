From: "macaquinyho" <macaquinyho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freeipa: ipa-client-automount fails with No module named 'SSSDConfig'
Date: Tue, 11 Feb 2025 14:21:40 +0000
Message-ID: <380853.c2650968494@nixpkgs.nixlore.dev>
In-Reply-To: <380853@nixpkgs.nixlore.dev>
References: <380853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380853#issuecomment-2650968494
X-GitHub-Login: macaquinyho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed the issue with ipa-client-automount not finding SSSDConfig recently too. Do you happen to know if this tool ever worked in nixos, or has it been broken all along?

It's the first time I tried using it. 

Anyways, it will never work as it modifies `/etc/sssd/sssd.conf` and `/etc/nsswitch.conf`.

On another note, I managed to get it working with the config of my comment above and adding to the autofs config "+auto.master". Before I had the whole config empty. 

I may make a PR that includes changes to `ipa.nix` and `nsswitch.nix`
