From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mbpfan: remove syslog.target
Date: Thu, 04 Apr 2024 00:11:20 +0000
Message-ID: <301267.rc1550663498@nixpkgs.nixlore.dev>
In-Reply-To: <301267.patch.678bc2cec53b@nixpkgs.nixlore.dev>
References: <301267@nixpkgs.nixlore.dev> <301267.patch.678bc2cec53b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301267#discussion_r1550663498
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mbpfan.nix b/nixos/modules/services/misc/mbpfan.nix
> @@ -70,12 +69,12 @@ in {
> [...]
> -    environment.etc."mbpfan.conf".source = settingsFile;
> +    environment.etc."mbpfan.conf".source = cfgfile;
>  
>      systemd.services.mbpfan = {
>        description = "A fan manager daemon for MacBook Pro";
>        wantedBy = [ "sysinit.target" ];
> -      after = [ "syslog.target" "sysinit.target" ];
> +      after = [ "sysinit.target" ];

Would you please move the other changes to a separate commit? They seem unrelated with the title of the PR.
