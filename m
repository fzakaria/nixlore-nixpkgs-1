From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/h2o: ACME support + fixups; h2o: add passthru.tests
Date: Sat, 22 Feb 2025 02:32:47 +0000
Message-ID: <383282.rc1966399817@nixpkgs.nixlore.dev>
In-Reply-To: <383282.rc1965581774@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev> <383282.rc1965581774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282#discussion_r1966399817
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
> @@ -189,6 +269,45 @@ in
> [...]
> +            !(builtins.hasAttr "hosts" h2oConfig)
> +            || builtins.all (
> +              host:
> +              let
> +                hasKeyPlusCert = attrs: (attrs.key-file or "") != "" && (attrs.certificate-file or "") != "";
> +              in
> +              # TLS not used
> +              (lib.attrByPath [ "listen" "ssl" ] null host == null)

It seems more cases these are just used to map over the string list… which is probably more efficient than mapping an attrset’s values.
