From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Fri, 26 Jul 2024 23:31:53 +0000
Message-ID: <326623.rc1693689658@nixpkgs.nixlore.dev>
In-Reply-To: <326623.rc1693662614@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev> <326623.rc1693662614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#discussion_r1693689658
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/openvpn3.nix b/nixos/modules/programs/openvpn3.nix
> @@ -1,43 +1,116 @@
> [...]
> +    log-service = mkOption {
> +      description = "Log service configuration";
> +      default = { };
> +      type = submodule {
> +        options = {
> +          settings = mkOption {
> +            description =
> +              "Options stored in {file}`/etc/openvpn3/log-service.json` configuration file";

This is (and the following) formatting is by `nixfmt-rfc-style` which is [specified][1] by `default.nix` so I am unsure if I should manually rollback the lines (given that it would move them back again). Correct me if I am wrong

[1]: https://github.com/NixOS/nixpkgs/blob/master/shell.nix#L28
