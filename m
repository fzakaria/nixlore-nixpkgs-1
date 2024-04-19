From: "aktaboot" <aktaboot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixoS fails to boot at stage 1
Date: Fri, 19 Apr 2024 09:02:29 +0000
Message-ID: <305136.c2066144417@nixpkgs.nixlore.dev>
In-Reply-To: <305136@nixpkgs.nixlore.dev>
References: <305136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305136#issuecomment-2066144417
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes this explains it! if it's another vm, the disk uuid which identifies the disk that nixos will boot on is not the same as the one in the previous vm. One way to prevent this is by using by-label instead of by-uuid to identify the disk to boot on. 
This requires you to set labels on the partitions: here is an example https://nixos.org/manual/nixos/stable/#sec-installation-manual-partitioning-formatting
