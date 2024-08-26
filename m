From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: init at 1.300049.1
Date: Mon, 26 Aug 2024 22:30:03 +0000
Message-ID: <337212.c2311218842@nixpkgs.nixlore.dev>
In-Reply-To: <337212@nixpkgs.nixlore.dev>
References: <337212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337212#issuecomment-2311218842
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened an issue upstream about `start-amazon-cloudwatch-agent`.

https://github.com/aws/amazon-cloudwatch-agent/issues/1319

We might be able to get away with using `ExecStartPre` to call `config-translator`:

```nix
${cfg.package}/bin/config-translator \
  -input /etc/amazon-cloudwatch-agent/amazon-cloudwatch-agent.json \
  -input-dir /etc/amazon-cloudwatch-agent/amazon-cloudwatch-agent.d \
  -mode auto \
  -output /run/amazon-cloudwatch-agent/amazon-cloudwatch-agent.toml
```

Then we'll make `ExecStart` do:

```nix
${cfg.package}/bin/amazon-cloudwatch-agent \
  -config /run/amazon-cloudwatch-agent/amazon-cloudwatch-agent.toml \
  -envconfig /run/amazon-cloudwatch-agent/env-config.json \
  -otelconfig /run/amazon-cloudwatch-agent/amazon-cloudwatch-agent.yaml \
  -pidfile /run/amazon-cloudwatch-agent/amazon-cloudwatch-agent.pid
```

Reference: https://github.com/aws/amazon-cloudwatch-agent/blob/v1.300045.0/cmd/start-amazon-cloudwatch-agent/path.go#L67-L79
