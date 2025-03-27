From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kafka: Added cluster/MirrorMaker testcase
Date: Thu, 27 Mar 2025 11:49:12 +0000
Message-ID: <317496.rc2016346018@nixpkgs.nixlore.dev>
In-Reply-To: <317496.rc2015055435@nixpkgs.nixlore.dev>
References: <317496@nixpkgs.nixlore.dev> <317496.rc2015055435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317496#discussion_r2016346018
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kafka/mirrormaker.nix b/nixos/tests/kafka/mirrormaker.nix
> @@ -0,0 +1,242 @@
> [...]
> +        serviceConfig.StateDirectory = "apache-kafka";
> +      };
> +    };
> +
> +    extraKafkaConfig = {
> +      kafkaa1 = {
> +        services.apache-kafka = {
> +          clusterId = builtins.readFile "${clusterAId}";

Put back in the hardcoded UUIDs now.
