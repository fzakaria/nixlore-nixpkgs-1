From: "orzklv" <orzklv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/e-imzo: initialize module
Date: Sun, 30 Mar 2025 17:14:15 +0000
Message-ID: <393835.rc2020203559@nixpkgs.nixlore.dev>
In-Reply-To: <393835.rc2020152341@nixpkgs.nixlore.dev>
References: <393835@nixpkgs.nixlore.dev> <393835.rc2020152341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393835#discussion_r2020203559
X-GitHub-Login: orzklv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/e-imzo.nix b/nixos/modules/services/security/e-imzo.nix
> @@ -0,0 +1,39 @@
> [...]
> +      description = "E-IMZO, uzbek state web signing service";
> +      documentation = [ "https://github.com/xinux-org/e-imzo" ];
> +
> +      after = [ "network-online.target" "graphical.target" ];
> +      wants = [ "network-online.target" "graphical.target" ];
> +      wantedBy = [ "default.target" ];
> +
> +      serviceConfig = {

Brother, I tested it via root and it works, buuuut, the issue is that e-imzo expects Xorg env variable (navbar icon to be showed up for proper use), so I thought I need to run this service as user service after graphical.target which worked very well on my side. 
https://github.com/xinux-org/e-imzo/blob/d25e55993ec26c9ca2b8fa12fc37d7153f8654f9/module.nix#L32-L51

For this PR I removed rest garbage and submitted it.

**Regarding to:**

> Please also specify User and Group, otherwise I think it will run as root by default.

Please, correct me if I'm wrong, I thought this is the way of running service as user or I did it wrong?
