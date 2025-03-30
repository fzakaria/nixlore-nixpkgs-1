From: "fredrikr79" <fredrikr79@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/php-fpm: enable systemd watchdog
Date: Sun, 30 Mar 2025 12:13:34 +0000
Message-ID: <394441.c2764530717@nixpkgs.nixlore.dev>
In-Reply-To: <394441@nixpkgs.nixlore.dev>
References: <394441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394441#issuecomment-2764530717
X-GitHub-Login: fredrikr79
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol it's the `systemd_interval` that is related to systemd watchdogs. When `WatchdogSec` is set in the service, FPM is able to configure it's `systemd_interval` automatically to some value (not necessarily the default of 10) for determining how often to ping the service. This enables watchdog support for FPM.
