From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Fri, 09 Feb 2024 01:10:42 +0000
Message-ID: <285660.rc1483764301@nixpkgs.nixlore.dev>
In-Reply-To: <285660.patch.d4a8dd84ba6d@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev> <285660.patch.d4a8dd84ba6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#discussion_r1483764301
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xppen.nix b/nixos/modules/programs/xppen.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +    system.activationScripts.xppen.text = with pkgs; ''
> +      install -m 755 -d "/var/lib/pentablet/conf/xppen"
> +
> +      readarray -d "" files < <(find ${xppen}/usr/lib/pentablet/conf -type f -print0)
> +
> +      for file in "''${files[@]}"; do
> +        file_new="/var''${file#${xppen + "/usr"}}"

```suggestion
      readarray -d "" files < <(find ${cfg.package}/usr/lib/pentablet/conf -type f -print0)

      for file in "''${files[@]}"; do
        file_new="/var''${file#${cfg.package + "/usr"}}"
```
