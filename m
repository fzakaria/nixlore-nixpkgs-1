From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.linux-builder: Disable evaluation
Date: Mon, 07 Oct 2024 11:19:57 +0000
Message-ID: <268574.rc1790031045@nixpkgs.nixlore.dev>
In-Reply-To: <268574.rc1788966194@nixpkgs.nixlore.dev>
References: <268574@nixpkgs.nixlore.dev> <268574.rc1788966194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268574#discussion_r1790031045
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
> @@ -103,6 +103,19 @@ in
> [...]
> +    nix.channel.enable = false;
> +    # remote builder uses `nix-daemon` (ssh-ng:) or `nix-store --serve` (ssh:)
> +    # --force: do not complain when missing
> +    # TODO: install a store-only nix
> +    #       https://github.com/NixOS/rfcs/blob/master/rfcs/0134-nix-store-layer.md#detailed-design
> +    environment.extraSetup = ''
> +      rm --force $out/bin/{nix-instantiate,nix-build,nix-shell,nix-prefetch*,nix}
> +    '';

Which commands do you need to run?

Would an opt-in option be sufficient for your purposes? Something like:
```suggestion
    environment.extraSetup = mkIf (!cfg.nix.evaluator.enable) ''
      rm --force $out/bin/{nix-instantiate,nix-build,nix-shell,nix-prefetch*,nix}
    '';
```

Currently it's meant to simulate a store-only `nix`, so there's little benefit to this code as is, except manage expectations when we can reduce the linux builder's closure by only incorporating a store-only build of `nix`.
