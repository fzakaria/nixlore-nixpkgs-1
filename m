From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia-container-toolkit: allow to provide CSV files
Date: Tue, 27 May 2025 09:38:56 +0000
Message-ID: <401840.rc2108724914@nixpkgs.nixlore.dev>
In-Reply-To: <401840.patch.1948ad4bb5aa@nixpkgs.nixlore.dev>
References: <401840@nixpkgs.nixlore.dev> <401840.patch.1948ad4bb5aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401840#discussion_r2108724914
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -11,6 +11,10 @@
>        [ "virtualisation" "containers" "cdi" "dynamic" "nvidia" "enable" ]
>        [ "hardware" "nvidia-container-toolkit" "enable" ]
>      )
> +    (lib.mkRenamedOptionModule
> +      [ "hardware" "nvidia-container-toolkit" "suppressNvidiaDriverAssertion" ]
> +      [ "hardware" "nvidia-container-toolkit" "suppress-nvidia-driver-assertion" ]

This one's not an upstream flag, it's on our side right? Could've kept `camelCase` then.

And for options that correspond to upstream flags verbatim, I wonder if we should follow the `settings` pattern (even though we post-process some chosen options)
