From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-container-toolkit: add `suppressNvidiaDriverAssertion` option
Date: Thu, 02 Jan 2025 12:13:52 +0000
Message-ID: <362197.rc1900820398@nixpkgs.nixlore.dev>
In-Reply-To: <362197.rc1885813096@nixpkgs.nixlore.dev>
References: <362197@nixpkgs.nixlore.dev> <362197.rc1885813096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362197#discussion_r1900820398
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

Regarding the current name, there already is `nvidia` in `hardware.nvidia-container-toolkit` so you can reduce this `noDriverAssertion`. Some people also say that verbs work better than nouns, and that active voice is better than passive which would suggest something like `disableDriverAssertion`, `disableDriverCheck`. But also there's no need to have a negation in the name, so you could have `checkDriver` with `default = false` (just an `mkEnableOption`). The less specific name is of little concern because we should include the option name in the assertion's message anyway

@wolfgangwalther makes me think along the lines of replacing the `hardware.nvidia.package` option with a `hardware.nvidia.driver = mkOption { ...; type = oneOf [ package (enum [ "WSL" ]) ]`, so that the computed locations would special-case for WSL and use the /usr/...` path. Might be over-engineering though
