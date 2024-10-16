From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] protonvpn-gui: 4.4.4 -> 4.6.0
Date: Wed, 16 Oct 2024 13:49:05 +0000
Message-ID: <343204.rc1803150532@nixpkgs.nixlore.dev>
In-Reply-To: <343204.rc1802958033@nixpkgs.nixlore.dev>
References: <343204@nixpkgs.nixlore.dev> <343204.rc1802958033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343204#discussion_r1803150532
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonvpn-gui/default.nix b/pkgs/applications/networking/protonvpn-gui/default.nix
> @@ -14,6 +14,7 @@
>    proton-vpn-connection,
>    proton-vpn-killswitch,
>    proton-vpn-killswitch-network-manager,
> +  proton-vpn-local-agent,

EDIT: That package is used only in protonvpn for now. I think it's safe to add it in the same PR as a individual commit. Also, currently they are updating this package every time they do a bump to the protonvpn version, so it's better to make sure that all packages are updated at the same time so there isn't a situation where a PR, protonvpn might not work because the PR for the local-agent is not yet merged.

That being said, with the current commit tree structure, protonvpn-gui is always in a buildable state, no matter what commit is being selected. Just to confirm, I've selected the commit right before the package update and it built without any issues.
