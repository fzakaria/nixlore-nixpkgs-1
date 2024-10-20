From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ssh: disable `authorizedKeysInHomedir` by default (v2)
Date: Sun, 20 Oct 2024 21:47:17 +0000
Message-ID: <350097.c2425239327@nixpkgs.nixlore.dev>
In-Reply-To: <350097@nixpkgs.nixlore.dev>
References: <350097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350097#issuecomment-2425239327
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Warn when only pubkey authentication is configured, keys are only taken from declarative configuration, and no user has an SSH key configured.

Why warn rather than error? In this case, don't we know that remote access will be broken, or are there cases where this is a sensible config?

If users don't want remote access, they can `services.openssh.enable = false;`.
