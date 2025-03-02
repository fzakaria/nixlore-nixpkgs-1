From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildkite-agent: override buildVersion sentinel value to fix crashes
Date: Sun, 02 Mar 2025 16:22:58 +0000
Message-ID: <386414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386414
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Buildkite introduced a weird check that determines whether the bootstrap agent path (?) matches the binary that the agent was started from:

https://github.com/buildkite/agent/pull/3123

They did this to work around some issues with the internal development flows. However, this check is toggled by whether or not the `buildNumber` compile-time variable is set to the special `x` sentinel value.

In their publicly released binaries (which we do not use, of course), this is set to some other value. In Nix builds they are at the default sentinel value, causing crashes at startup because of the wrapper script not matching the binary path:

```
buildkite-agent: fatal: check binary paths: mismatched buildkite-agent paths: host="/nix/store/rmp9g00bppi8yimr0ngnx6490w196in8-buildkite-agent-3.89.0/bin/.buildkite-agent-wrapped" bootstrap="/nix/store/rmp9g00bppi8yimr0ngnx6490w196in8-buildkite-agent-3.89.0/bin/buildkite-agent"
```

To work around this we just set the build "number" to `nix`.

Relates: TVL [b/439](https://b.tvl.fyi/issues/439)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/386414
base-commit: 0f0e3b3b5ca1c98ce3467e84937e4b74b885d9c7
