From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/draupnir: init, nixosTests.draupnir: init
Date: Thu, 05 Jun 2025 15:52:33 +0000
Message-ID: <400194.rc2129174269@nixpkgs.nixlore.dev>
In-Reply-To: <400194.patch.4b153aad5d36@nixpkgs.nixlore.dev>
References: <400194@nixpkgs.nixlore.dev> <400194.patch.4b153aad5d36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400194#discussion_r2129174269
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,210 @@
> [...]
> +            readOnly = true;
> +            default = "/var/lib/draupnir";
> +            description = ''
> +              The path Draupnir will store its state/data in.
> +
> +              ::: {.warning}
> +              This option is read-only.
> +              :::

I added this warning, because unlike the option reference in the manual, https://search.nixos.org/options hides the fact that this is a read-only option.

E.g. https://nixos.org/manual/nixos/unstable/options#opt-services.kanidm.serverSettings.db_path vs https://search.nixos.org/options?channel=unstable&show=services.kanidm.serverSettings.db_path
