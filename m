From: "satoqz" <satoqz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openbao: init, 2.2.0 -> 2.2.1
Date: Fri, 25 Apr 2025 10:16:40 +0000
Message-ID: <394995.r2793661806@nixpkgs.nixlore.dev>
In-Reply-To: <394995@nixpkgs.nixlore.dev>
References: <394995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394995#pullrequestreview-2793661806
X-GitHub-Login: satoqz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Some background on the `ui` and `hsm` options based on our discussion in the openbao-questions Matrix channel:

- Building with `ui` does not increase binary size all too much (on aarch64-darwin it goes from 108M to 118M) so we assume it's fine to enable it by default.

- `hsm` is currently only verified as functional on `x86_64-linux`, even though it might just work fine on `*-linux` and `*-darwin`, but needs testing. OpenBao GitHub releases only include `hsm` variants for `x86_64-linux` for this reason. For parity maybe consider only enabling `hsm` by default for `x86_64-linux`, not any Linux? Binary size impact of `hsm` is close to none.

cc @cipherboy, does anything stand against distributing an hsm-enabled build by default on `x86_64-linux`?

Reviewed-by: satoqz <satoqz@users.noreply.github.com>
