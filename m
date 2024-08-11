From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kafka: Added cluster/MirrorMaker testcase
Date: Sun, 11 Aug 2024 20:11:24 +0000
Message-ID: <317496.rc1713050478@nixpkgs.nixlore.dev>
In-Reply-To: <317496.patch.fcaf5c3cac80@nixpkgs.nixlore.dev>
References: <317496@nixpkgs.nixlore.dev> <317496.patch.fcaf5c3cac80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317496#discussion_r1713050478
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kafka/cluster.nix b/nixos/tests/kafka/cluster.nix
> @@ -0,0 +1,170 @@
> [...]
> +  };
> +
> +  kafkaNodes = builtins.mapAttrs (_: val: mkMerge [ val kafkaConfig ]) extraKafkaConfig;
> +in
> +{
> +  name = "kafka-cluster";
> +  meta = with pkgs.lib.maintainers; {
> +    maintainers = [ nequissimus ];

I don't like assigning new things to someone else, could you set yourself as the maintainer of these new test?
CC @NeQuissimus in case you're also interested
