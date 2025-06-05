From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/draupnir: init, nixosTests.draupnir: init
Date: Thu, 05 Jun 2025 16:05:33 +0000
Message-ID: <400194.rc2129198003@nixpkgs.nixlore.dev>
In-Reply-To: <400194.patch.4b153aad5d36@nixpkgs.nixlore.dev>
References: <400194@nixpkgs.nixlore.dev> <400194.patch.4b153aad5d36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400194#discussion_r2129198003
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,210 @@
> [...]
> +    )
> +    (mkRemovedOptionModule [ "services" "draupnir" "pantalaimon" ] ''
> +      `services.draupnir.pantalaimon.*` has been removed because it depends on the deprecated and vulnerable
> +      libolm library for end-to-end encryption and upstream support for Pantalaimon in Draupnir is limited.
> +      See <https://the-draupnir-project.github.io/draupnir-documentation/bot/encryption> for details.
> +      If you nontheless require E2EE via Pantalaimon, you can configure `services.pantalaimon-headless.instances`
> +      yourself and use that with `services.draupnir.settings.pantalaimon` and `services.draupnir.pantalaimonPasswordFile`.
> +    '')

As mentioned in https://github.com/NixOS/nixpkgs/pull/400194#issuecomment-2940693210, I removed the Pantalaimon "shortcut" options.
Initially they were simply copied over from `nixos/mjolnir`.
I have fairly strong opinions on this. Pantalaimon is deprecated, marked as insecure in nixpkgs and should no longer be used.

Upstream is also very vocal about not recommending using Pantalaimon with Draupnir:
- https://the-draupnir-project.github.io/draupnir-documentation/bot/encryption
- https://the-draupnir-project.github.io/draupnir-documentation/shared/dogfood#e2ee-support

Those that for some reason want to use Pantalaimon with Draupnir anyway can configure `services.pantalaimon-headless.instances` on their own.
I do not believe carrying over the options from `services.mjolnir.pantalaimon` is worth the complexity and a VM test for it would not be run by hydra.nixos.org anyway because `olm` is marked as insecure and thus skipped.
