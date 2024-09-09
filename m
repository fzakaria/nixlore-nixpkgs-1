From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] headscale (module and package): 0.22.3 -> 0.23.0
Date: Mon, 09 Sep 2024 14:59:10 +0000
Message-ID: <340054.rc1750430577@nixpkgs.nixlore.dev>
In-Reply-To: <340054.rc1747142639@nixpkgs.nixlore.dev>
References: <340054@nixpkgs.nixlore.dev> <340054.rc1747142639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340054#discussion_r1750430577
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -424,33 +487,45 @@ in {
> [...]
>      (mkRenamedOptionModule ["services" "headscale" "tls" "certFile"] ["services" "headscale" "settings" "tls_cert_path"])
>      (mkRenamedOptionModule ["services" "headscale" "tls" "keyFile"] ["services" "headscale" "settings" "tls_key_path"])
> -    (mkRenamedOptionModule ["services" "headscale" "aclPolicyFile"] ["services" "headscale" "settings" "acl_policy_path"])
> +    (mkRenamedOptionModule ["services" "headscale" "aclPolicyFile"] ["services" "headscale" "settings" "policy" "path"])
> +
> +    # TODO(kradalby): figure out why these are not working?
> +    # Since 0.23.0
> +    # (mkRenamedOptionModule ["services" "headscale" "settings" "db_type"] ["services" "headscale" "settings" "database" "type"])

I don't think you can rewrite settings through multiple renamedOptionModule. Just delete the old ones and only add the ones required from 0.22.0 to 0.23.0
