From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: init at 1.300049.1
Date: Wed, 28 Aug 2024 07:42:34 +0000
Message-ID: <337212.rc1734156704@nixpkgs.nixlore.dev>
In-Reply-To: <337212.rc1733174292@nixpkgs.nixlore.dev>
References: <337212@nixpkgs.nixlore.dev> <337212.rc1733174292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337212#discussion_r1734156704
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

Opened an issue upstream: https://github.com/aws/amazon-cloudwatch-agent/issues/1320

Will see if we can get away with either just touching that file to create an empty one or adding a logs configuration (not sure if it'll crash due to fake AWS credentials).
