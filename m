From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: 1.15.0-rc.3 -> 1.17.5
Date: Thu, 02 Jan 2025 19:53:59 +0000
Message-ID: <367769.rc1901212446@nixpkgs.nixlore.dev>
In-Reply-To: <367769.rc1900785860@nixpkgs.nixlore.dev>
References: <367769@nixpkgs.nixlore.dev> <367769.rc1900785860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367769#discussion_r1901212446
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/cdi-generate.nix

Hi! I am checking some behaviors with the hooks and in particular with https://github.com/NixOS/nixpkgs/issues/366109.

When I'm done with the checks I'll move it out of draft. In FHS distros (e.g. ubuntu) I see that hooks are not working as expected and I want to understand what is going on exactly. Similar with NixOS containers, although different, given we don't have ldcache we'd need to fallback to LD_LIBRARY_PATH, but I don't see a good strategy there, given OCI hooks don't allow us to "augment" the envvar (e.g. LD_LIBRARY_PATH=something/new:$LD_LIBRARY_PATH).

I could just bump the version and continue these checks in parallel but let me do a quick check and if I see it's taking longer than expected we can just bump and investigate afterwards.
