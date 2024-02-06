From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/appliance-repart-image: boot directly to UKI
Date: Tue, 06 Feb 2024 21:29:20 +0000
Message-ID: <286691.c1930781755@nixpkgs.nixlore.dev>
In-Reply-To: <286691@nixpkgs.nixlore.dev>
References: <286691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286691#issuecomment-1930781755
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like this change. I think you're reducing the term appliance to mean virtual appliance (which you indeed could just replace entirely to update). However appliance can also mean hardware appliance. You would update images based hardware appliances by updating partition (e.g. with systemd-sysupdate). For that to work, however, you need a boot loader. Even for virtual appliances it often makes sense to leverage partition based updates. 

Only in very niche cases would you actually completely drop the bootloader. In the general case, I believe, you want a  boot loader.
