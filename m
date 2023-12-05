From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/transmission: fixes #258793
Date: Tue, 05 Dec 2023 18:38:26 +0000
Message-ID: <267319.c1841394792@nixpkgs.nixlore.dev>
In-Reply-To: <267319@nixpkgs.nixlore.dev>
References: <267319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267319#issuecomment-1841394792
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having a _single_ option which is something like `services.transmission.enableSystemdHardening`, would make it more visible to the user, that hardening is enabled

Tools to help for that:
- `systemd-analyze security` (without a parameter) is a first tool.
- https://discourse.nixos.org/t/systemd-sandboxing-audit/20581

> and would make it much easier to disable, instead of having to throw in 20+ statements, and find their default values.

Since such global option is considered useful by you, maybe you could propose it in another PR, I guess it could be made a `enableHardening` or rather `allowHardening` option in [serviceOptions](https://github.com/NixOS/nixpkgs/blob/44a8d8f0450c47125db0d47e17ffdc8f8cc93834/nixos/lib/systemd-unit-options.nix#L284) to be used in a `mkIf` guard in each service instead of just gathering the settings after a "hardening" comment. Either by slow adoption or by a treewide change. But again I think that « hardening » in itself may be a concept too vague to be useful.

> Ie. that it's not able to run in a nixos container, with no real way to just disable the hardening is rather annoying.

I do agree and hope that `services.transmission` should work in a container, this is the main goal of this PR to fix that. The service was proven to be too much hardened, this PR relaxes it. To resolve the tension between security and usability I chose to first starting with an educated guess for the strongest working security settings, and then relaxing specific part of it when it has brought justified problems into light, like here in the container case. But it's hard to guess all problems in advance. Thanks all of you for your understanding.
