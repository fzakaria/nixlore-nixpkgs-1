From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renode: add aarch64-darwin support
Date: Fri, 11 Dec 2026 21:32:13 +0000
Message-ID: <600942.c7635599716@nixpkgs.nixlore.dev>
In-Reply-To: <600942@nixpkgs.nixlore.dev>
References: <600942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600942#issuecomment-7635599716
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600942`
Commit: `1b59a4226bec2403ea83d345bbfc623ad5fa7c2c`

---
### `x86_64-linux`

  ✅ 2 packages built:

- renode
- renode-unstable

---

Additional checks on x86_64-linux, with the results above:

- `renode --version`: `1.17.1+gite91f8232…` (`renode`) and `1.17.0-unstable-2026-10-12+git59f8f5d0…` (`renode-unstable`).
- Headless `scripts/single-node/sifive_fe310.resc` with a UART file backend: Zephyr boots to `shell>`.
- `renode-test tests/platforms/STM32F4_Discovery.robot` passes for `renode` and `renode-unstable`. Thus the removal of the `renode` dev launcher does not break `renode-test`.
- `$out/lib/renode` keeps `lib/` and `Lib/` as separate directories on Linux, as before.

One small, non-blocking point: on Darwin, the `makeWrapper` command for `renode-test` ends with a trailing `\` before the end of `postInstall`. It works, but a later edit can easily break it. You can move the platform-specific flags into a list (for example `lib.optionals stdenv.hostPlatform.isLinux [ … ]` with `lib.escapeShellArgs`) so that the command always ends in the common part.

I cannot test on Darwin. LGTM for Linux.
