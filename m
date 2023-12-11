From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/oauth2-proxy{,-nginx}:_renamed_from_oauth?= =?utf-8?q?2=5Fproxy,_also_renamed_the_servi=E2=80=A6?=
Date: Mon, 11 Dec 2023 14:09:27 +0000
Message-ID: <273233.rc1422518544@nixpkgs.nixlore.dev>
In-Reply-To: <273233.patch.a19b4b84b0db@nixpkgs.nixlore.dev>
References: <273233@nixpkgs.nixlore.dev> <273233.patch.a19b4b84b0db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273233#discussion_r1422518544
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/oauth2-proxy-nginx.nix b/nixos/modules/services/security/oauth2-proxy-nginx.nix
> @@ -0,0 +1,70 @@
> [...]
> +in
> +{
> +  options.services.oauth2-proxy.nginx = {
> +    proxy = mkOption {
> +      type = types.str;
> +      default = config.services.oauth2-proxy.httpAddress;
> +      defaultText = literalExpression "config.services.oauth2-proxy.httpAddress";
> +      description = lib.mdDoc ''

\> `with lib`
\> `lib.mdDoc`

This is why I don't like `with`.
