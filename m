From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lm_sensors: fix build, split outputs, modernize and remove perl from library closure
Date: Wed, 22 Jan 2025 13:00:44 +0000
Message-ID: <373242.c2607188481@nixpkgs.nixlore.dev>
In-Reply-To: <373242@nixpkgs.nixlore.dev>
References: <373242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373242#issuecomment-2607188481
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think either this change or a different one relating to lm_sensors has broken the hardware.fancontrol option.

The service it creates exec's `/nix/store/4r3d2jbp7c3rjpsa1x1y4xs6qj696mxc-lm-sensors-3.6.0-bin/sbin/fancontrol /nix/store/irri99z9vq2db39nx8phfwpv3i6is1vg-fancontrol.conf`

but the sbin dir no longer exists, so it should be bin/fancontrol instead right?
