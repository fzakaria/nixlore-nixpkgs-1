From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teleport: 14.0.3 -> 14.1.1, teleport_13: 13.4.3 -> 13.4.5, teleport_12: 12.4.22 -> 12.4.23
Date: Wed, 15 Nov 2023 12:30:01 +0000
Message-ID: <267269.c1812454094@nixpkgs.nixlore.dev>
In-Reply-To: <267269@nixpkgs.nixlore.dev>
References: <267269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267269#issuecomment-1812454094
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `teleport_12` fails to build for me, nixos x86_64:

That's weird. It passed ofborg, builds for me and consistently produces the same `yarnHash`.

If I'm reading the source code of `fetch-yarn-deps`, this is a hash mismatch for an individual yarn package? Seems to be `get-intrinsic` https://github.com/gravitational/teleport/blob/561b0a21d50aa6fee9fb5fdb7b5a89e696284ab2/yarn.lock#L8105-L8108

And it seems to match the checksum:

```console
$ curl -sS https://registry.yarnpkg.com/get-intrinsic/-/get-intrinsic-1.1.1.tgz | sha512sum
91666b9d5338d900a2100d888356c6f338e820c3a0c56c1808478d77063a4effdc392786a5ca17e295c77ca53134a56802b9eb12bd9ef6cae7031c4622b692f5  -
```
