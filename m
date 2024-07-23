From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/openssh: Add settings to comply with RFC42
Date: Tue, 23 Jul 2024 19:13:49 +0000
Message-ID: <316111.rc1688584013@nixpkgs.nixlore.dev>
In-Reply-To: <316111.patch.58cb4b15ef92@nixpkgs.nixlore.dev>
References: <316111@nixpkgs.nixlore.dev> <316111.patch.58cb4b15ef92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316111#discussion_r1688584013
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -26,10 +26,103 @@ let
> [...]
> +    lib.concatStringsSep "\n"
> +      (lib.mapAttrsToList renderSingleValue (lib.filterAttrs (n: v: n != "_module" && v != null) blockSettings));
> +  orderableBlocks = blockName: blockSettings: {
> +    inherit blockName;
> +    inherit (blockSettings) priority;
> +    blockSettings = builtins.removeAttrs blockSettings [ "priority" ];
> +  };
> +  renderSettingsBlocks = blockType: settingsBlock: lib.concatStringsSep "\n\n" (map (block: buildSettingsBlock blockType block.blockName block.blockSettings) (lib.sortProperties (lib.mapAttrsToList orderableBlocks settingsBlock)));

This is a little difficult to read however, please split that across multiple lines.
