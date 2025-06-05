From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/draupnir: init, nixosTests.draupnir: init
Date: Thu, 05 Jun 2025 16:11:51 +0000
Message-ID: <400194.rc2129210053@nixpkgs.nixlore.dev>
In-Reply-To: <400194.patch.4b153aad5d36@nixpkgs.nixlore.dev>
References: <400194@nixpkgs.nixlore.dev> <400194.patch.4b153aad5d36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400194#discussion_r2129210053
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,210 @@
> [...]
> +
> +        ::: {.warning}
> +        Read upstream's note on Pantalaimon and E2EE support (or lack thereof) in general:
> +        <https://the-draupnir-project.github.io/draupnir-documentation/bot/encryption> and
> +        <https://the-draupnir-project.github.io/draupnir-documentation/shared/dogfood#e2ee-support>.
> +        :::
> +      '';
> +    };

I kept it at top-level.
Should be easier to spot this way and I don't think there are even remotely enough secrets to justify making this truly generic.
I am open to move those into `services.draupnir.secrets.accessToken` and `services.draupnir.secrets.pantalaimon.password` nonetheless.
Just not free-form.

https://search.nixos.org/options?channel=unstable&show=services.forgejo.secrets for reference by what I mean by "truly generic".
