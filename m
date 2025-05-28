From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/stalwart-mail: webadmin improperly configured
Date: Wed, 28 May 2025 21:06:54 +0000
Message-ID: <411351.c2917615253@nixpkgs.nixlore.dev>
In-Reply-To: <411351@nixpkgs.nixlore.dev>
References: <411351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411351#issuecomment-2917615253
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most notably the update to 0.12.x requires an irreversible db format migration, before which users should be warned to back up their DB just in case.  My current work-around suggestion would be to set `services.stalwart-mail.settings.server.listener.<something>.protocol="http";` as that will make it use the correct package due to [this logic](https://github.com/NixOS/nixpkgs/blob/11cfd5642a4803def7da6881c475345e8d2720b4/nixos/modules/services/mail/stalwart-mail.nix#L112)
