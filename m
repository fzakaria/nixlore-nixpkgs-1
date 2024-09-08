From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tests: don't include switch-to-configuration in DUT by default
Date: Sun, 08 Sep 2024 11:38:46 +0000
Message-ID: <340445.rc1749199216@nixpkgs.nixlore.dev>
In-Reply-To: <340445.r2288515387@nixpkgs.nixlore.dev>
References: <340445@nixpkgs.nixlore.dev> <340445.r2288515387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340445#discussion_r1749199216
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
> @@ -226,6 +226,11 @@ in
>  
>      # Squelch warning about unset system.stateVersion
>      system.stateVersion = lib.mkDefault lib.trivial.release;
> +
> +    # Don't pull in switch-to-configuration. This is mostly a Hydra optimization,
> +    # so we don't rebuild all the tests every time switch-to-configuration-ng changes.
> +    system.switch.enable = lib.mkDefault false;
> +    system.switch.enableNg = lib.mkDefault false;

Don’t set `enableNg`, just `enable` is enough to get it out of the closure. Disabling `enableNg` might result in tests that opt‐in getting the old `switch-to-configuration` instead.
