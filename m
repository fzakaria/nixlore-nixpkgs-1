From: "grandafrato" <grandafrato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: unstable fails to load luks encrypted btrfs drive
Date: Thu, 11 Jul 2024 01:11:52 +0000
Message-ID: <303246.c2221802974@nixpkgs.nixlore.dev>
In-Reply-To: <303246@nixpkgs.nixlore.dev>
References: <303246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303246#issuecomment-2221802974
X-GitHub-Login: grandafrato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I have an idea of where this error comes from, since I had a similar problem, and so I had to change the drive uuid from the one that would be reported reported by `mkswap` to the one reported by `cryptsetup luksUUID /dev/my_encrypted_swap_disk`. I'm not an expert, but I believe it has something to do with `mkswap` being unaware of the disk's encryption scheme, so it give the wrong UUID.
