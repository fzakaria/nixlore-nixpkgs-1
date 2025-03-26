From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kafka: Added cluster/MirrorMaker testcase
Date: Wed, 26 Mar 2025 21:53:13 +0000
Message-ID: <317496.rc2015049348@nixpkgs.nixlore.dev>
In-Reply-To: <317496.patch.fcaf5c3cac80@nixpkgs.nixlore.dev>
References: <317496@nixpkgs.nixlore.dev> <317496.patch.fcaf5c3cac80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317496#discussion_r2015049348
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kafka/cluster.nix b/nixos/tests/kafka/cluster.nix
> @@ -0,0 +1,197 @@
> [...]
> +        machine.wait_until_succeeds(
> +          "journalctl -o cat -u apache-kafka.service | grep 'Kafka Server started'"
> +        )
> +
> +        machine.wait_until_succeeds(
> +          """
> +            journalctl -o cat -u apache-kafka.service | grep 'INFO \[BrokerLifecycleManager id=1\] Incarnation [[:alpha:]] of broker [[:digit:]] in cluster ${toString (builtins.readFile clusterId)}'
> +          """

```suggestion
          f"""
            journalctl -o cat -u apache-kafka.service | grep 'INFO \[BrokerLifecycleManager id=1\] Incarnation [[:alpha:]] of broker [[:digit:]] in cluster {Path(clusterId).read_text().strip()}'
          """
```
