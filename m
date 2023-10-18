From: "tomeon" <tomeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] `loginctl` user lingering configuration revisited
Date: Wed, 18 Oct 2023 01:43:44 +0000
Message-ID: <261319.c1767474498@nixpkgs.nixlore.dev>
In-Reply-To: <261319@nixpkgs.nixlore.dev>
References: <261319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261319#issuecomment-1767474498
X-GitHub-Login: tomeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ToxicFrog -- thank you for the feedback!

_Re_ (1) sounds good; thanks for the shot of confidence.
_Re_ (2)/(3), I've updated the `update-users-groups.pl` script to use an approach similar to that used by `switch-to-configuration.pl`; that is, [substitute occurrences of `@systemd@` with `${config.systemd.package}`](https://github.com/NixOS/nixpkgs/blob/55b7c77df29efdde3e93fe0930eb56d338e56934/nixos/modules/system/activation/activatable-system.nix#L36), and then look for systemd's utilities relative to that substituted path.  WDYT?
