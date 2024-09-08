From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/logrotate: harden systemd unit
Date: Sun, 08 Sep 2024 07:17:14 +0000
Message-ID: <339050.rc1749114479@nixpkgs.nixlore.dev>
In-Reply-To: <339050.patch.01d0b0b68340@nixpkgs.nixlore.dev>
References: <339050@nixpkgs.nixlore.dev> <339050.patch.01d0b0b68340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339050#discussion_r1749114479
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -240,12 +240,55 @@ in
> [...]
> +          "CAP_SETGID"
> +        ];
> +        DevicePolicy = "closed";
> +        LockPersonality = true;
> +        MemoryDenyWriteExecute = true;
> +        NoNewPrivileges = true;
> +        PrivateDevices = true;
> +        PrivateNetwork = true;

Not sure about this one, logrotate can send emails through `${mailutils}/bin/mail`.
