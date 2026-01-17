From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.resolved: Move to systemd tooling
Date: Sat, 17 Jan 2026 00:35:46 +0000
Message-ID: <416720.c3762371461@nixpkgs.nixlore.dev>
In-Reply-To: <416720@nixpkgs.nixlore.dev>
References: <416720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416720#issuecomment-3762371461
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke systemd initrd when the host doesn't use resolved, because options are implicitly set when `services.resolved.enable` is enabled, but not when its enabled for initrd.

Defaults should never be set in config section. If you want defaults created nested options.
