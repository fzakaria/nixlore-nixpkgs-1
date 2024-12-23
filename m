From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/less: add lessopen=null default changelog entry to 25.05
Date: Mon, 23 Dec 2024 20:52:38 +0000
Message-ID: <367737.rc1896114603@nixpkgs.nixlore.dev>
In-Reply-To: <367737.patch.9254f4d02353@nixpkgs.nixlore.dev>
References: <367737@nixpkgs.nixlore.dev> <367737.patch.9254f4d02353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367737#discussion_r1896114603
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -119,6 +119,8 @@
>  
>  - `linuxPackages.nvidiaPackages.dc_520` has been removed since it is marked broken and there are better newer alternatives.
>  
> +- `programs.less.lessopen` is now null by default. To restore the previous behaviour, set it to `''${lib.getBin pkgs.lesspipe "lesspipe.sh"} %s''`.

```suggestion
- `programs.less.lessopen` is now null by default. To restore the previous behaviour, set it to `''|${lib.getExe' pkgs.lesspipe "lesspipe.sh"} %s''`.
```
