From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networkd: get rid of *Config attributes in lists
Date: Mon, 20 May 2024 15:27:50 +0000
Message-ID: <312472.rc1606929117@nixpkgs.nixlore.dev>
In-Reply-To: <312472.rc1605893751@nixpkgs.nixlore.dev>
References: <312472@nixpkgs.nixlore.dev> <312472.rc1605893751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312472#discussion_r1606929117
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -1627,34 +1627,21 @@ let
> [...]
> -        type = types.addCheck (types.attrsOf unitOption) check.netdev.sectionWireGuardPeer;
> -        description = ''
> -          Each attribute in this set specifies an option in the
> -          `[WireGuardPeer]` section of the unit.  See
> -          {manpage}`systemd.netdev(5)` for details.
> -        '';
> -      };
> +  mkSubsectionType = oldKey: checkF:

I called it subsection because it's one level deeper than matchConfig/networkConfig/... in the Nix abstraction.
That said, I wouldn't worry too much since I plan to rip this out with my bare hands right after the 24.11 branch-off.
