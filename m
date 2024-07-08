From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/glance: init module
Date: Mon, 08 Jul 2024 10:40:07 +0000
Message-ID: <323743.rc1668401682@nixpkgs.nixlore.dev>
In-Reply-To: <323743.rc1667982051@nixpkgs.nixlore.dev>
References: <323743@nixpkgs.nixlore.dev> <323743.rc1667982051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323743#discussion_r1668401682
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/glance.nix b/nixos/modules/services/web-apps/glance.nix
> @@ -0,0 +1,135 @@
> [...]
> +    port = lib.mkOption {
> +      description = "Glance port to listen on";
> +      default = 8080;
> +      type = types.port;
> +    };
> +
> +    settings = mkOption {
> +      type = settingsFormat.type;

I tried it out with this patch: https://gist.github.com/h7x4/caf28ce4eda95ef3b4aa3bd5f9349d3c

I also edited the default `pages` value (with example) to exist within the submodule, so that it doesn't disappear the moment you set anything within `services.glance.settings`.

Tested with `nix build .#nixosTests.glance` and verified that the options in the nixos manual (`nix build .#htmlDocs.nixosManual.x86_64-linux`) looks sane.
