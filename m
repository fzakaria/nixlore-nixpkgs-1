From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: init at 1.300049.1
Date: Tue, 27 Aug 2024 19:39:03 +0000
Message-ID: <337212.c2313365274@nixpkgs.nixlore.dev>
In-Reply-To: <337212@nixpkgs.nixlore.dev>
References: <337212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337212#issuecomment-2313365274
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait. This daemon respawns itself as a child? cursed terror....
> 
> I'm honestly baffled and slightly scared by the quality of both ssm-agent and cloudwatch-agent.

I think this is because they want to make `start-amazon-cloudwatch-agent` a single "platform-agnostic" entrypoint.

Unfortunately, it's a bit of a mess.

It tries to absorb some responsibilities that should really belong to the platform's native init system (e.g. systemd, launchd, [PowerShell Service cmdlets](https://learn.microsoft.com/en-us/powershell/scripting/samples/managing-services)) like the `agent.run_as_user` JSON configuration option which controls what user the agent runs as.

There's also the hardcoded paths issue with `start-amazon-cloudwatch-agent` itself. `config-translator` and `amazon-cloudwatch-agent` seem to be much better with this since these `/opt/aws/amazon-cloudwatch-agent/*` paths are overridable defaults.

Both of these make it difficult to use their provided systemd unit configuration verbatim (relies on `start-amazon-cloudwatch-agent`) which is why this PR needs to rewrite it to be more idiomatic to systemd.
