From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Tue, 09 Apr 2024 15:56:54 +0000
Message-ID: <302136.rc1557903369@nixpkgs.nixlore.dev>
In-Reply-To: <302136.patch.bfad74e57c38@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev> <302136.patch.bfad74e57c38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#discussion_r1557903369
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +        if isInt             v then toString v
> +        else if isString     v then "\"${v}\""
> +        else if true  ==     v then "True"
> +        else if false ==     v then "False"
> +        else throw "unsupported type ${typeOf v}: ${(lib.generators.toPretty {}) v}";
> +    };
> +  };
> +  firefly-iii-env = (fireflyEnvVars settings);

Please move this into the module in a wrapper package
