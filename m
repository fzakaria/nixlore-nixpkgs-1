From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rabbitmq-server: Fix building on Darwin
Date: Sun, 05 Jan 2025 09:08:19 +0000
Message-ID: <371045.c2571555418@nixpkgs.nixlore.dev>
In-Reply-To: <371045@nixpkgs.nixlore.dev>
References: <371045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371045#issuecomment-2571555418
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still doesn't build on darwin for me:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 371045`

---
### `x86_64-darwin`

  :x: 3 packages failed to build:

- rabbitmq-server
- rabbitmq-server.doc
- rabbitmq-server.man
```
> Running phase: installCheckPhase
> Distribution failed: {{:shutdown, {:failed_to_start_child, :net_kernel, {:EXIT, :nodistribution}}}, {:child, :undefined, :net_sup_dynamic, {:erl_distribution, :start_link, [%{name: :"rabbitmqcli-747-rabbit@nohost", supervisor: :net_sup_dynamic, net_tickintensity: 4, net_ticktime: 60, name_domain: :shortnames, clean_halt: false}]}, :permanent, false, 1000, :supervisor, [:erl_distribution]}}
```
It's still missing `__darwinAllowLocalNetworking = true;`
