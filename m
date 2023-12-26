From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rspamd-trainer: init; rspamd-trainer: init at unstable-2023-11-27
Date: Tue, 26 Dec 2023 05:45:21 +0000
Message-ID: <261789.rc1436254450@nixpkgs.nixlore.dev>
In-Reply-To: <261789.patch.80d88736dac6@nixpkgs.nixlore.dev>
References: <261789@nixpkgs.nixlore.dev> <261789.patch.80d88736dac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261789#discussion_r1436254450
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rspamd-trainer.nix b/nixos/modules/services/mail/rspamd-trainer.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +    systemd = {
> +      services.rspamd-trainer = {
> +        description = "Spam/ham trainer for rspamd";
> +        serviceConfig = {
> +          ExecStart = "${pkgs.rspamd-trainer}/bin/rspamd-trainer";
> +          WorkingDirectory = "/var/lib/rspamd-trainer";
> +          StateDirectoryMode = "750";

why would you need this ?
