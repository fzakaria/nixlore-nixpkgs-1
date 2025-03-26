From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kafka: Added cluster/MirrorMaker testcase
Date: Wed, 26 Mar 2025 22:00:08 +0000
Message-ID: <317496.rc2015055435@nixpkgs.nixlore.dev>
In-Reply-To: <317496.patch.4fd8bff9d87b@nixpkgs.nixlore.dev>
References: <317496@nixpkgs.nixlore.dev> <317496.patch.4fd8bff9d87b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317496#discussion_r2015055435
X-GitHub-Login: pbsds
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

It seems the f-string strick won't work here, consider hard-coding the uuids, we want to avoid `readFile` from store paths
