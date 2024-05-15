From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use Filebeat service due to hard-coded default.
Date: Wed, 15 May 2024 12:46:14 +0000
Message-ID: <280535.c2112427858@nixpkgs.nixlore.dev>
In-Reply-To: <280535@nixpkgs.nixlore.dev>
References: <280535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280535#issuecomment-2112427858
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here, I tried to get it working with `output = lib.mkForce { logstash = ...}` but it doesn't work also...

I copied the [service](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/services/logging/filebeat.nix), renamed `services.filebeat` to `my-services.filebeat` (except for `systemd.services.filebeat`), removed [the default option for elasticsearch](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/services/logging/filebeat.nix#L138-L154) completly and it's working now.

If anyone has a solution how to clear the default value please tell us :)
