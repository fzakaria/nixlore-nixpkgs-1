From: "lukts30" <lukts30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libguestfs-appliance-debian: init at 1.54.1
Date: Sun, 16 Feb 2025 20:06:47 +0000
Message-ID: <381224.c2661594969@nixpkgs.nixlore.dev>
In-Reply-To: <381224@nixpkgs.nixlore.dev>
References: <381224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381224#issuecomment-2661594969
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just having access to the upstream blessed (fedora) appliance in `nixpkgs` makes testing / validating newer `libguestfs` versions easier. It also does not really add maintainer overhead as it only wraps a tar file. It's `src` can also easily be overridden to point to someone else build `libguestfs-make-fixed-appliance -xz` etc. 

So my preferred path forward would be:
- 1st commit changes `li/libguestfs/package.nix` and adds `--enable-appliance-format-auto`
- 2nd commit introduces the new `li/libguestfs-appliance-debian/package.nix`
	- with updated `meta.description`
	- split `buildPhase` & `installPhase` 
- 3rd commit changes `li/libguestfs-with-appliance/package.nix`
	- sets `appliance = libguestfs-appliance-debian` & enables `aarch64-linux`
	- also need to relax the version warning while still making sure that mishaps do not happen in the future... 
		- not sure what the right check would be
- 4th commit changes `libguestfs/package.nix`
	- removes the hydra opt-out
- 5th commit (optionally) renames the "old" `libguestfs-appliance` & changes description to avoid confusion
