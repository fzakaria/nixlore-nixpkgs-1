From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap-exporter: Set persistent user
Date: Tue, 09 Jul 2024 10:13:52 +0000
Message-ID: <325796.c2217244688@nixpkgs.nixlore.dev>
In-Reply-To: <325796@nixpkgs.nixlore.dev>
References: <325796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325796#issuecomment-2217244688
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The exporters.nix code will automatically generate persistent users if DynamicUser=false that automatically default to `users.users."${name}-exporter"` and use those, so this would not run as root.

See https://github.com/NixOS/nixpkgs/blob/2f5751b78de9e237e3142fb4a12f2724c187639c/nixos/modules/services/monitoring/prometheus/exporters.nix#L233-L253

SupplementaryGroups would also be an option, but you would have to also conjure a group and refer to a systemd.service whose name is an implementation detail.
