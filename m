From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] systemd: make systemd-ssh-generator work
Date: Thu, 13 Feb 2025 14:18:00 +0000
Message-ID: <372979.rc1954586178@nixpkgs.nixlore.dev>
In-Reply-To: <372979.rc1941962129@nixpkgs.nixlore.dev>
References: <372979@nixpkgs.nixlore.dev> <372979.rc1941962129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372979#discussion_r1954586178
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -633,14 +576,80 @@ in
> [...]
> -
> +        services.sshd-keygen = {
> +          description = "SSH Host Keys Generation";
> +          unitConfig = {
> +            ConditionFileNotEmpty = map (k: "|!${k.path}") cfg.hostKeys;
> +          };
> +          serviceConfig = {
> +            Type = "oneshot";

I tried this in a vm and it's as I said before, sshd.service won't be able to start if you delete the host keys and RemainAfterExit is `yes`.
