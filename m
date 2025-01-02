From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: add `suppressNvidiaDriverAssertion` option
Date: Thu, 02 Jan 2025 23:01:28 +0000
Message-ID: <362197.rc1901357866@nixpkgs.nixlore.dev>
In-Reply-To: <362197.rc1885813096@nixpkgs.nixlore.dev>
References: <362197@nixpkgs.nixlore.dev> <362197.rc1885813096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362197#discussion_r1901357866
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -37,6 +37,15 @@
>          '';
>        };
>  
> +      noNvidiaDriverAssertion = lib.mkOption {

> checkDriver with default = false (just an mkEnableOption)

Oh sorry I just got lost in words, that would need to have been `checkDriver = mkEnableOption ... // { default = true; }`

> How about suppressNvidiaDriverAssertion?

I'd still make the argument about omitting "Nvidia". As for suppress/disable/enable/do/dont/etc. I've no strong opinion
