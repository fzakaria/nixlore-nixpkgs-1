From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netexec: init at 1.1.0
Date: Tue, 09 Jan 2024 17:36:01 +0000
Message-ID: <275531.rc1446406821@nixpkgs.nixlore.dev>
In-Reply-To: <275531.patch.07520a61c593@nixpkgs.nixlore.dev>
References: <275531@nixpkgs.nixlore.dev> <275531.patch.07520a61c593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275531#discussion_r1446406821
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/netexec/default.nix b/pkgs/tools/security/netexec/default.nix
> @@ -0,0 +1,172 @@
> [...]
> +          rev = "d370e6359a410063b2c9c68f6572c3b5fb178a38";
> +          hash = "sha256-Jozn4lKAnLQ2I53+bx0mFY++OH5P4KyqVmrS5XJUY3E=";
> +        };
> +      };
> +      bloodhound-py = super.bloodhound-py.overridePythonAttrs (old: {
> +        propagatedBuildInputs =
> +          lib.lists.remove super.impacket old.propagatedBuildInputs
> +          ++ [ self.impacket ];

The point of creating `packageOverrides` is, that all packages in the consumed set use the overriden dependencies. So this construct is unnecessary.
