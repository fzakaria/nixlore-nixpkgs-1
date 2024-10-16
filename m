From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] protonvpn-gui: 4.4.4 -> 4.6.0
Date: Wed, 16 Oct 2024 14:06:07 +0000
Message-ID: <343204.rc1803182555@nixpkgs.nixlore.dev>
In-Reply-To: <343204.rc1802958033@nixpkgs.nixlore.dev>
References: <343204@nixpkgs.nixlore.dev> <343204.rc1802958033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343204#discussion_r1803182555
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonvpn-gui/default.nix b/pkgs/applications/networking/protonvpn-gui/default.nix
> @@ -14,6 +14,7 @@
>    proton-vpn-connection,
>    proton-vpn-killswitch,
>    proton-vpn-killswitch-network-manager,
> +  proton-vpn-local-agent,

It builds, sure, because the package is simply ignored but it just doesn't make sense for pvpn-gui 4.4.4 to have it in its build closure.

If someone were to look at what changes were done in order to make 4.6.0 work by looking at the git commits, they wouldn't see the local-agent being added unless they opened a browser and had a look at this PR.

It's clearer for the diff of 4.6.0 to be the one adding the package to pvpn-gui. That way it also reverts to a sensible state.
