From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swapspace: init module
Date: Tue, 15 Oct 2024 03:24:11 +0000
Message-ID: <348588.rc1800390424@nixpkgs.nixlore.dev>
In-Reply-To: <348588.rc1800221887@nixpkgs.nixlore.dev>
References: <348588@nixpkgs.nixlore.dev> <348588.rc1800221887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348588#discussion_r1800390424
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/swapspace.nix b/nixos/modules/services/system/swapspace.nix
> @@ -0,0 +1,106 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      documentation = [ "man:swapspace(8)" ];
> +      description = "Swapspace, a dynamic swap space manager";
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = "${lib.getExe cfg.package} -c ${configFile}";
> +        Restart = "always";
> +        RestartSec = 30;

I am unfamiliar with systemd and nix in general, but how does nix know about the upstream systemd config? I didn't add it anywhere in the service.

The other pr adds those as well.
