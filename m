From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] systemd: make systemd-ssh-generator work
Date: Wed, 05 Feb 2025 17:40:39 +0000
Message-ID: <372979.rc1943393959@nixpkgs.nixlore.dev>
In-Reply-To: <372979.rc1941962129@nixpkgs.nixlore.dev>
References: <372979@nixpkgs.nixlore.dev> <372979.rc1941962129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372979#discussion_r1943393959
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

I'm not sure about that. Previously our sshd service always checked for missing host keys before start.
From my understanding this won't work if we use `RemainAfterExit=yes` (please correct me if i'm wrong).
Also the unit only triggers if any of the host keys are empty files or missing.
