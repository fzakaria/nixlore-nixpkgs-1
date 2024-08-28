From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: init at 1.300049.1
Date: Wed, 28 Aug 2024 00:16:06 +0000
Message-ID: <337212.rc1733661613@nixpkgs.nixlore.dev>
In-Reply-To: <337212.rc1733174292@nixpkgs.nixlore.dev>
References: <337212@nixpkgs.nixlore.dev> <337212.rc1733174292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337212#discussion_r1733661613
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/amazon-cloudwatch-agent.nix b/nixos/tests/amazon-cloudwatch-agent.nix
> @@ -0,0 +1,27 @@
> [...]
> +      };
> +
> +    testScript = ''
> +      start_all()
> +
> +      machine.wait_for_file("/etc/amazon-cloudwatch-agent/amazon-cloudwatch-agent.json")
> +      machine.wait_for_file("/etc/amazon-cloudwatch-agent/amazon-cloudwatch-agent.d/placeholder.json")
> +      machine.wait_for_file("/run/amazon-cloudwatch-agent/amazon-cloudwatch-agent.pid")

https://logs.ofborg.org/?key=nixos/nixpkgs.337212&attempt_id=eeca2e0e-3caa-4928-9802-617bb85390c2

System service is failing to come up due to some missing configurations required when running in on-premises mode (what it thinks the NixOS VM is).

Also looks like using the parent directory for `writeText` isn't behaving as expected. Should probably use `writeTextDir` or `runCommand` instead.
