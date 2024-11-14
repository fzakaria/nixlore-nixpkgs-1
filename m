From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] remarshal_0_17: init at 0.17.1; pkgs.formats.yaml_1_1: rename from pkgs.formats.yaml
Date: Thu, 14 Nov 2024 01:28:35 +0000
Message-ID: <354687.rc1841399083@nixpkgs.nixlore.dev>
In-Reply-To: <354687.patch.963d55910869@nixpkgs.nixlore.dev>
References: <354687@nixpkgs.nixlore.dev> <354687.patch.963d55910869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354687#discussion_r1841399083
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/remarshal_0_17/package.nix b/pkgs/by-name/re/remarshal_0_17/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    ruamel-yaml
> +    tomlkit
> +    u-msgpack-python
> +  ];
> +
> +  nativeCheckInputs = [ pythonPackages.pytestCheckHook ];
> +
> +  passthru.updateScript = throw "This package is pinned to 0.17.1 for YAML 1.1 support";

Using a throw here breaks the nixpkgs-update updateScript service, if the intent is just to disable the bot for this package could the disable comment be used instead?

`# nixpkgs-update: no auto update`
