From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: add `suppressNvidiaDriverAssertion` option
Date: Thu, 02 Jan 2025 20:45:00 +0000
Message-ID: <362197.rc1901246846@nixpkgs.nixlore.dev>
In-Reply-To: <362197.rc1885813096@nixpkgs.nixlore.dev>
References: <362197@nixpkgs.nixlore.dev> <362197.rc1885813096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362197#discussion_r1901246846
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -37,6 +37,15 @@
>          '';
>        };
>  
> +      noNvidiaDriverAssertion = lib.mkOption {

How about `suppressNvidiaDriverAssertion`? The name would imply that the assertion is enabled by default and the option can suppress the assertion. I think it's clearer than a `mkEnableOption` whose default value is `true`.
