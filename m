From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace `<command> | systemd-cat` with `systemd-cat <command>`
Date: Tue, 07 Nov 2023 18:07:32 +0000
Message-ID: <266093.rc1385338853@nixpkgs.nixlore.dev>
In-Reply-To: <266093.rc1385338092@nixpkgs.nixlore.dev>
References: <266093@nixpkgs.nixlore.dev> <266093.rc1385338092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266093#discussion_r1385338853
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hadoop/hadoop.nix b/nixos/tests/hadoop/hadoop.nix
> @@ -176,22 +176,22 @@ import ../make-test-python.nix ({ package, ... }: {
> [...]
>      nn1.succeed("systemctl start hdfs-namenode")
>      nn1.wait_for_open_port(9870)
>      nn1.wait_for_open_port(8022)
>      nn1.wait_for_open_port(8020)
>  
>      # Bootstrap NN2 from NN1 and start it
> -    nn2.succeed("sudo -u hdfs hdfs namenode -bootstrapStandby 2>&1 | systemd-cat")
> +    nn2.succeed("sudo -u hdfs systemd-cat hdfs namenode -bootstrapStandby 2>&1")

Yes, missed this.
