From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-plugin: init at unstable-2025-01-28
Date: Thu, 31 Oct 2024 10:42:29 +0000
Message-ID: <352330.r2407581963@nixpkgs.nixlore.dev>
In-Reply-To: <352330@nixpkgs.nixlore.dev>
References: <352330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352330#pullrequestreview-2407581963
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spotted the completions being installed in the wrong place?

For example bash:
`share/bash-completion/completions/bash/swaylock-plugin`
instead of
`share/bash-completion/completions/swaylock-plugin`

maybe just fix it in `postInstall` or better fix it upstream? ;)

Upstream line at fault?
https://github.com/mstoeckl/swaylock-plugin/blob/00e4f9336df974a4319592afa5a9b1ee90cfd5ca/completions/meson.build#L19

Also not required but maybe you would be willing to add [versionCheckHook](https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook) or [testers.testVersion](https://nixos.org/manual/nixpkgs/unstable/#tester-testVersion)?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 352330`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- swaylock-plugin
