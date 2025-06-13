From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sharkey: init at 2025.4.3
Date: Fri, 13 Jun 2025 13:34:06 +0000
Message-ID: <411635.rc2145111867@nixpkgs.nixlore.dev>
In-Reply-To: <411635.patch.11d8fbb0b62f@nixpkgs.nixlore.dev>
References: <411635@nixpkgs.nixlore.dev> <411635.patch.11d8fbb0b62f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411635#discussion_r2145111867
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sharkey.nix b/nixos/modules/services/web-apps/sharkey.nix
> @@ -0,0 +1,301 @@
> [...]
> +          wantedBy = [ "multi-user.target" ];
> +          startLimitBurst = 5;
> +          startLimitIntervalSec = 60;
> +          environment.MISSKEY_CONFIG_DIR = "/run/sharkey";
> +
> +          preStart = ''
> +            ln -s ${configFile} /run/sharkey/default.yml
> +          '';

This is a bit of a nitpick and I'm sure this way would also work fine, but I think there are better alternatives to using a `preStart` script for this:

- Instead of using `ln` in `preStart`, you could use `BindReadOnlyPaths` to link the config file.
- This depends on the setting of `RuntimeDirectory` below (which is unlikely to change, but I personally like to make this explicit). When using `BindReadOnlyPaths`, you can use the `%t` directive to refer to the relevant base runtime directory. Combining these two, you arrive at `BindReadOnlyPaths = "${configFile}:%t/${serviceConfig}/default.yml` (along adding `rec` above)
- Instead of using `RuntimeDirectory`, we could use `ConfigurationDirectory` along with `environment.etc` symlinking as it is arguably more semantically applicable (the [clickhouse module](https://github.com/NixOS/nixpkgs/blob/93bc5f9751a3e59e8375efdad733c742ea09b300/nixos/modules/services/databases/clickhouse.nix) uses a similar approach). I initially thought Sharkey didn't use the runtime directory at all, but then found you use `/run/sharkey/environment` in the config example as well as the NixOS tests.
