From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightning-terminal: init at 0.12.4-alpha
Date: Fri, 03 May 2024 03:37:49 +0000
Message-ID: <302886.rc1588634957@nixpkgs.nixlore.dev>
In-Reply-To: <302886.patch.0a7ab11fd91a@nixpkgs.nixlore.dev>
References: <302886@nixpkgs.nixlore.dev> <302886.patch.0a7ab11fd91a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302886#discussion_r1588634957
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lightning-terminal/default.nix b/pkgs/applications/blockchains/lightning-terminal/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +      fixup_yarn_lock yarn.lock
> +      yarn install --offline --frozen-lockfile --ignore-scripts --no-progress --non-interactive
> +      patchShebangs node_modules/
> +    '';
> +  };
> +
> +  vendorHash = "sha256-MwVTmwOb0wW2e9lEbr/Pm2IhHXizwEgaw5j+x8+XA+E=";
> +  ldflags = [ "-s" "-w" "-X" "github.com/lightningnetwork/lnd/build.Commit=lightning-terminal-" "-X" "github.com/lightningnetwork/lnd/build.CommitHash=" "-X" "github.com/lightningnetwork/lnd/build.GoVersion=" "-X" "github.com/lightningnetwork/lnd/build.RawTags=litd,autopilotrpc,signrpc,walletrpc,chainrpc,invoicesrpc,watchtowerrpc,neutrinorpc,peersrpc" "-X" "github.com/lightninglabs/lightning-terminal.appFilesPrefix=" "-X" "github.com/lightninglabs/lightning-terminal.Commit=" "-X" "github.com/lightninglabs/loop.Commit=v0.26.6-beta" "-X" "github.com/lightninglabs/pool.Commit=v0.6.4-beta.0.20231003174306-80d8854a0c4b" "-X" "github.com/lightninglabs/taproot-assets.Commit=v0.3.2" ];

Do we need all the flags? Some of them don't appear to be set (like GoVersion and CommitHash)
