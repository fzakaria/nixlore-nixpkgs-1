From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Tue, 13 May 2025 13:30:13 +0000
Message-ID: <406725.c2876536804@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-2876536804
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I could update this to build from scratch, but I don’t see the added security benefit. All other Linux distributions download from `repo.nordvpn.com` ([.deb](https://repo.nordvpn.com/deb/nordvpn/debian/) or [.rpm](https://repo.nordvpn.com/yum/nordvpn/centos/)) via their [install script](https://downloads.nordcdn.com/apps/linux/install.sh). I’ve also noticed that [ExpressVPN extracts their .deb](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ex/expressvpn/package.nix). Fortunately, building from source is nearly complete thanks to [community efforts](https://github.com/NordSecurity/nordvpn-linux/issues/355#issuecomment-2480381945). Regardless, I’m not convinced there’s a significant advantage. Lmk your thoughts, thanks!
> 
> You are right that most distributions fetch the `.deb` or `.rpm` packages from `repo.nordvpn.com` using the official install script, and that ExpressVPN follows a similar approach in Nixpkgs by extracting the `.deb` archive.
> 
> However, the key issue here is **trust and verifiability**.
> 
> At the moment, there's no reliable way to verify that the binaries provided on `repo.nordvpn.com` are actually built from the publicly available sources. By using those prebuilt packages, **we are implicitly trusting the vendor** without any way to independently validate the build integrity.
> 
> One of the strengths of Nix is its focus on reproducibility. Building from source allows us (most of the time) to produce reproducible outputs. This enables a verifiable 1-to-1 mapping between the source code and the resulting binaries, which significantly improves the security of the software supply chain.
> 
> Fortunately, thanks to recent community efforts, we’re getting close to being able to build the client fully from source.
> 
> That’s why I believe it’s worth pushing in that direction.

Gotcha. A malicious attacker might *somehow* tamper with their binaries. Building from source is the secure way to go. Ok, will do, thanks!
