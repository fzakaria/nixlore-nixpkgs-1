From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libguestfs with appliance by default
Date: Tue, 11 Feb 2025 17:03:03 +0000
Message-ID: <278954.c2651474211@nixpkgs.nixlore.dev>
In-Reply-To: <278954@nixpkgs.nixlore.dev>
References: <278954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278954#issuecomment-2651474211
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think porting supermin to NixOS will be quite difficult; the code is very much distro-specific and the currently supported distros (Fedora, Debian, ...) are nothing like NixOS. Another option would be to build a fixed appliance (like the ones being distributed at https://download.libguestfs.org/binaries/appliance/) in a debian guest using vmTools.runInLinuxImage and [libguestfs-make-fixed-appliance](https://libguestfs.org/libguestfs-make-fixed-appliance.1.html). I've implemented this because I needed an aarch64 libguestfs appliance, which is currently not available as a binary, and it works quite well. The downside is that we'll depend on Debian (or another distro supported by supermin) to package new versions of libguestfs, but the maintenance burden for us would be minimal. I could make a PR using that approach, although the builder is currently a little bit hacky because libguestfs-make-fixed-appliance fails to test the appliance it has built due to nested KVM virtualization not being supported in the vmTools VM (probably due to https://github.com/NixOS/nixpkgs/issues/300084). What do you think?

I've made a PR using this approch here: https://github.com/NixOS/nixpkgs/pull/381224
