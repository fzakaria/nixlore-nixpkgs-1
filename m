From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mosh: add `programs.mosh.openFirewall`
Date: Wed, 13 Dec 2023 06:32:29 +0000
Message-ID: <273313.rc1424905194@nixpkgs.nixlore.dev>
In-Reply-To: <273313.patch.5a211498edf9@nixpkgs.nixlore.dev>
References: <273313@nixpkgs.nixlore.dev> <273313.patch.5a211498edf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273313#discussion_r1424905194
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mosh.nix b/nixos/modules/programs/mosh.nix
> @@ -1,36 +1,29 @@
> [...]
>  
> -  config = mkIf cfg.enable {
> -    environment.systemPackages = with pkgs; [ mosh ];
> -    networking.firewall.allowedUDPPortRanges = [ { from = 60000; to = 61000; } ];
> -    security.wrappers = mkIf cfg.withUtempter {
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.mosh ];
> +    networking.firewall.allowedUDPPortRanges = lib.mkIf cfg.openFirewall [ { from = 60000; to = 61000; } ];

`mkIf` is not needed here.

```suggestion
    networking.firewall.allowedUDPPortRanges = lib.optional cfg.openFirewall { from = 60000; to = 61000; };
```
