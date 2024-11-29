From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: remove duplicate use of the tempAddresses parameter
Date: Fri, 29 Nov 2024 11:56:08 +0000
Message-ID: <348517.c2507665766@nixpkgs.nixlore.dev>
In-Reply-To: <348517@nixpkgs.nixlore.dev>
References: <348517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348517#issuecomment-2507665766
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also still not entirely sure there isn't some reason it's done in both places.

I originally added the option in https://github.com/NixOS/nixpkgs/pull/34492 using sysctl. This worked fine, but misleadingly the default of `networking.interfaces.<ifname>.preferTempAddress` only applied to interfaces that were declared with `networking.interfaces.<ifname> = { ... };`, not just any interface.

The udev rules were added later in https://github.com/NixOS/nixpkgs/pull/62835/commits/26317b02aeae3ae5f086f22822ccd9695df03bb8 to allow configured all interfaces, undeclared ones included. That was needed because the global `net.ipv6.conf.all` sysctls don't apply to existing interfaces, rendering them essentially useless as they're identical to `net.ipv6.default`. It's a [kernel bug](https://bugzilla.kernel.org/show_bug.cgi?id=11655) so old people essentially started to take accept it as normal behavior.

I guess that after about 15 years you could say the kernel is not going to fix that, so keeping only the udev rules makes sense, even if it sucks that we have to use udev for this.
