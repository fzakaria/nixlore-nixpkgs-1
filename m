From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-agent: add dependencies for its extensions
Date: Wed, 08 Nov 2023 19:50:29 +0000
Message-ID: <266310.c1802549566@nixpkgs.nixlore.dev>
In-Reply-To: <266310@nixpkgs.nixlore.dev>
References: <266310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266310#issuecomment-1802549566
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `systemd.services.<name>.path` is a general way to change `$PATH` for any services, while `runtimeDeps` is specific to `pkgs.waagent`.

Considering `waagent` is always used as a systemd service, we might want to deprecate `runtimeDeps` in favor of `systemd.services.waagent.path`.
