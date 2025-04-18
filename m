From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immersed: add option to open firewall ports and libraries for hardware encoding support
Date: Fri, 18 Apr 2025 19:58:30 +0000
Message-ID: <399766.rc2051060402@nixpkgs.nixlore.dev>
In-Reply-To: <399766.patch.aa2ccac11498@nixpkgs.nixlore.dev>
References: <399766@nixpkgs.nixlore.dev> <399766.patch.aa2ccac11498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399766#discussion_r2051060402
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/immersed.nix b/nixos/modules/programs/immersed.nix
> @@ -43,6 +49,14 @@ in
>      };
>  
>      environment.systemPackages = [ cfg.package ];
> +
> +    networking.firewall = lib.mkIf cfg.openPorts {

Might be helpful to add a comment linking to the following docs:

```suggestion
    # https://immersed.helpscoutdocs.com/article/23-connection-troubleshooting-linux
    networking.firewall = lib.mkIf cfg.openPorts {
```
