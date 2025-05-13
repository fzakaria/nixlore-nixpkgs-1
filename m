From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Tue, 13 May 2025 12:21:49 +0000
Message-ID: <406725.c2876290472@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-2876290472
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For such a security relevant package such as a vpn software, we should build from source if possible. I'm not sure why you want to avoid "leaking" the salt, since it can be easily extracted from the binary in the .deb you linked.
> 
> This would also allow us to patch out quirks such as relying on /usr

Your claims about salts are valid and correct! My earlier statement was based on an incorrect misunderstanding, and I've updated the comment accordingly.

Another way to address quirks is to make changes directly in the NordVPN repository, which was my implicit assumption for the next release.

I could update this to build from scratch, but I don’t see the added security benefit. All other Linux distributions download from `repo.nordvpn.com` ([.deb](https://repo.nordvpn.com/deb/nordvpn/debian/) or [.rpm](https://repo.nordvpn.com/yum/nordvpn/centos/)) via their [install script](https://downloads.nordcdn.com/apps/linux/install.sh). I’ve also noticed that [ExpressVPN extracts their .deb](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ex/expressvpn/package.nix). Fortunately, building from source is nearly complete thanks to [community efforts](https://github.com/NordSecurity/nordvpn-linux/issues/355#issuecomment-2480381945). Regardless, I’m not convinced there’s a significant advantage. Lmk your thoughts, thanks!
