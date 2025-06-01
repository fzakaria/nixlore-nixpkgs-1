From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pulsar-client: deduplicate derivation, update
Date: Sun, 01 Jun 2025 18:23:03 +0000
Message-ID: <411870.rc2119397243@nixpkgs.nixlore.dev>
In-Reply-To: <411870.rc2116379639@nixpkgs.nixlore.dev>
References: <411870@nixpkgs.nixlore.dev> <411870.rc2116379639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411870#discussion_r2119397243
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulsar-client/default.nix b/pkgs/development/python-modules/pulsar-client/default.nix
> @@ -1,133 +1,100 @@
> [...]
> +    # not avalilable in nixpkgs
> +    "apache-bookkeeper-client"
> +  ];
> +
> +  optional-dependencies = {
> +    functions = functionDependencies;
> +    avro = [ fastavro ];
> +    all = functionDependencies ++ [ fastavro ];

Done.
