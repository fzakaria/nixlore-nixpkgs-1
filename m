From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: init at 1.300049.1
Date: Tue, 27 Aug 2024 16:11:29 +0000
Message-ID: <337212.rc1733174292@nixpkgs.nixlore.dev>
In-Reply-To: <337212.patch.3d0e3156eafb@nixpkgs.nixlore.dev>
References: <337212@nixpkgs.nixlore.dev> <337212.patch.3d0e3156eafb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337212#discussion_r1733174292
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

Timed out waiting for the PID file to appear. Might need to move this check after the unit started check.

https://github.com/NixOS/nixpkgs/pull/337212/checks?check_run_id=29300675459
