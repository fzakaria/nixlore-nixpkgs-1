From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.linux-builder: Disable evaluation
Date: Mon, 07 Oct 2024 12:20:49 +0000
Message-ID: <268574.rc1790119312@nixpkgs.nixlore.dev>
In-Reply-To: <268574.rc1788966194@nixpkgs.nixlore.dev>
References: <268574@nixpkgs.nixlore.dev> <268574.rc1788966194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268574#discussion_r1790119312
X-GitHub-Login: Enzime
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

I want to run something like `nix build --rebuild` so ideally the `nix` command

If I'm understanding correctly, the default would be to include the `nix` command, which would be my preference as otherwise if your `linux-builder` gets in a bad state, it might be quite annoying/hard to bootstrap another one rather than be able to potentially fix it
