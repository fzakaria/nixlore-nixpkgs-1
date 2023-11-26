From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/systemd-timesyncd: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 26 Nov 2023 15:48:51 +0000
Message-ID: <270000.rc1405423692@nixpkgs.nixlore.dev>
In-Reply-To: <270000.rc1405408380@nixpkgs.nixlore.dev>
References: <270000@nixpkgs.nixlore.dev> <270000.rc1405408380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270000#discussion_r1405423692
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-timesyncd.nix b/nixos/tests/systemd-timesyncd.nix
> @@ -15,13 +15,14 @@ in {
> [...]
> -        "r /var/lib/systemd/timesync -"
> -        "d /var/lib/systemd -"
> -        "d /var/lib/private/systemd/timesync -"
> -        "L /var/lib/systemd/timesync - - - - /var/lib/private/systemd/timesync"
> -        "d /var/lib/private/systemd/timesync - systemd-timesync systemd-timesync -"
> -      ];
> +      systemd.tmpfiles.settings.systemd-timesyncd-test = {
> +        "/var/lib/systemd/timesync"."R" = { };

The R is more semantically correct if I understand the test correctly. That's why I changed it.
