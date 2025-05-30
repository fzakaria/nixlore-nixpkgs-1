From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pulsar-client: deduplicate derivation, update
Date: Fri, 30 May 2025 18:18:51 +0000
Message-ID: <411870.rc2116380060@nixpkgs.nixlore.dev>
In-Reply-To: <411870.patch.e7afe8614943@nixpkgs.nixlore.dev>
References: <411870@nixpkgs.nixlore.dev> <411870.patch.e7afe8614943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411870#discussion_r2116380060
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulsar-client/default.nix b/pkgs/development/python-modules/pulsar-client/default.nix
> @@ -1,133 +1,100 @@
> [...]
> +    functions = functionDependencies;
> +    avro = [ fastavro ];
> +    all = functionDependencies ++ [ fastavro ];
> +  };
> +
> +  nativeCheckInputs = [
> +    unittestCheckHook
> +  ] ++ lib.flatten (lib.attrValues (lib.filterAttrs (n: v: n != "all") optional-dependencies));

```suggestion
  ] ++ optional-dependencies.all;
```
if they are needed for the tests
