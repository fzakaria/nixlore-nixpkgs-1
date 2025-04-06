From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pkgs/top-level/config.nix: add selinux support
Date: Sun, 06 Apr 2025 16:27:34 +0000
Message-ID: <396168.c2781500236@nixpkgs.nixlore.dev>
In-Reply-To: <396168@nixpkgs.nixlore.dev>
References: <396168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396168#issuecomment-2781500236
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does that mean? You mean you want to apply labels to the inodes of the symlinks in /run/current-system?

Yeah, @numinit gave me the idea.

> That doesn't give you any security though. Things can just reach to the nix store directly to bypass things (many things just point to nix store directly after all to load things)

Fair though there's likely ways to prevent that. Another option is to "wrap" the store in a way that prevents it from having issues but gives it security.

> I think looking at apparmor might be a more fruitful route:
> 
> https://discourse.nixos.org/t/apparmor-on-nixos-roadmap/57217

That's fine but I think we shouldn't outright deny SELinux from existing and work being done.
