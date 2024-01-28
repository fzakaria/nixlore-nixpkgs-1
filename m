From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytest-django: tests fail due to sandbox on aarch64-darwin
Date: Sun, 28 Jan 2024 16:22:13 +0000
Message-ID: <284099.c1913650405@nixpkgs.nixlore.dev>
In-Reply-To: <284099@nixpkgs.nixlore.dev>
References: <284099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284099#issuecomment-1913650405
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They seem to only need access to localhost -- is that permissible in a sandboxed build?

Future self: this was fixed by adding `__darwinAllowLocalNetworking`, which seems to currently have zero mentions in the nixpkgs manual (or the nixos manual) or https://nix.dev/manual/nix/2.19/language/advanced-attributes.

Defined in nix: https://github.com/NixOS/nix/blob/40254092dd7bc402642b3fb4a66d4c999b3b7b0f/src/libstore/build/local-derivation-goal.cc#L2087

It adds `-D _ALLOW_LOCAL_NETWORKING=1` to the sandbox-exec call.
