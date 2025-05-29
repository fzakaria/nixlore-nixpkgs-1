From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pulsar-client: deduplicate derivation, update
Date: Thu, 29 May 2025 18:03:51 +0000
Message-ID: <411870.rc2114484372@nixpkgs.nixlore.dev>
In-Reply-To: <411870.patch.e7afe8614943@nixpkgs.nixlore.dev>
References: <411870@nixpkgs.nixlore.dev> <411870.patch.e7afe8614943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411870#discussion_r2114484372
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulsar-client/default.nix b/pkgs/development/python-modules/pulsar-client/default.nix
> @@ -1,133 +1,104 @@
> [...]
> +    # not avalilable in nixpkgs, doesn't seem to bother chromadb
> +    "apache-bookkeeper-client"
> +  ];
> +
> +  optional-dependencies = {
> +    functions = functionDependencies;
> +    avro = avroDependencies;
> +    all = functionDependencies ++ avroDependencies;

```suggestion
    lib.flatten (lib.attrValues (lib.filterAttrs (n: v: n != "all") optional-dependencies))
```
