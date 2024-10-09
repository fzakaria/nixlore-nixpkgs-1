From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/google-compute-config: avoid IFD
Date: Wed, 09 Oct 2024 07:24:51 +0000
Message-ID: <346654.c2401539866@nixpkgs.nixlore.dev>
In-Reply-To: <346654@nixpkgs.nixlore.dev>
References: <346654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346654#issuecomment-2401539866
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon a second look, I'm wondering if you wouldn't want this file to be present in stage 2 as well?
Because right now, you're only adding it to the initrd.

I think you'd want to add this to `environment.etc` and then do something like 
```
boot.initrd.extraFiles."etc/modprobe.d/gce-blacklist.conf" = {
  inherit (config.environment.etc."modprobe.d/gce-blacklist.conf") source;
};
```
