From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: multiple outputs for kernel targets
Date: Wed, 10 Jul 2024 13:18:00 +0000
Message-ID: <324419.rc1672253696@nixpkgs.nixlore.dev>
In-Reply-To: <324419.patch.3dccb26e6cc0@nixpkgs.nixlore.dev>
References: <324419@nixpkgs.nixlore.dev> <324419.patch.3dccb26e6cc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324419#discussion_r1672253696
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -128,10 +137,10 @@ let
>        ++ optionals withRust [ rustc rust-bindgen ]
>        ;
>  
> -    in (optionalAttrs isModular { outputs = [ "out" "dev" ]; }) // {
> +    in (optionalAttrs isModular { outputs = [ "out" "dev" ] ++ (lib.attrValues targetsToOutput); }) // {

We would end up wanting to have outputs even if the kernel wasn't built with module support.
