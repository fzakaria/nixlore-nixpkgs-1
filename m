From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: init at 1.300049.1
Date: Wed, 28 Aug 2024 06:26:50 +0000
Message-ID: <337212.rc1734066365@nixpkgs.nixlore.dev>
In-Reply-To: <337212.rc1733174292@nixpkgs.nixlore.dev>
References: <337212@nixpkgs.nixlore.dev> <337212.rc1733174292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337212#discussion_r1734066365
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

Hmm have `config-translator` working now, but the service starts and immediately crashes with this error:

```text
2024-08-28T06:06:41Z E! [telegraf] Error running agent: cannot resolve the configuration: cannot retrieve the configuration: unable to read the file file:/run/amazon-cloudwatch-agent/amazon-cloudwatch-agent.yaml: open /run/amazon-cloudwatch-agent/amazon-cloudwatch-agent.yaml: no such file or directory
```

Emitted from here:

https://github.com/aws/amazon-cloudwatch-agent/blob/v1.300045.0/cmd/amazon-cloudwatch-agent/amazon-cloudwatch-agent.go#L187

If I temporarily set `RuntimeDirectoryPreserve = true` so `/run/amazon-cloudwatch-agent` stays despite the constant restarts, only `amazon-cloudwatch-agent.toml` and `env-config.json` exist.

This is because `amazon-cloudwatch-agent.yaml` is deleted by `config-translator` if it generates one that just contains `null` (i.e. nothing in the JSON configuration is mapped to the YAML file).

https://github.com/aws/amazon-cloudwatch-agent/blob/v1.300045.0/cmd/config-translator/translator.go#L130

https://github.com/aws/amazon-cloudwatch-agent/blob/v1.300045.0/translator/cmdutil/translatorutil.go#L237

I don't see `start-amazon-cloudwatch-agent` excluding the `-otelconfig` option when this happens, so this isn't handled there either.
