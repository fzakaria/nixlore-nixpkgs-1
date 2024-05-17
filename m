From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS modules should not set environment variables to nix store paths
Date: Fri, 17 May 2024 12:14:53 +0000
Message-ID: <312224.c2117465232@nixpkgs.nixlore.dev>
In-Reply-To: <312224@nixpkgs.nixlore.dev>
References: <312224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312224#issuecomment-2117465232
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this only concerns sessions variables; env vars that are part of some long-running "session" that keeps its initial set of environment variables such as the user session.

Using nix store paths in env vars of i.e. systemd system services however is fine as they are restarted automatically upon activation when anything has changed.

Note again that the same is not true for user services however; they are not restarted upon activation.
