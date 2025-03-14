From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] systemd: make systemd-ssh-generator work
Date: Fri, 14 Mar 2025 16:31:51 +0000
Message-ID: <372979.rc1995889220@nixpkgs.nixlore.dev>
In-Reply-To: <372979.rc1995847116@nixpkgs.nixlore.dev>
References: <372979@nixpkgs.nixlore.dev> <372979.rc1995847116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372979#discussion_r1995889220
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -633,14 +576,80 @@ in
> [...]
> +          description = "SSH per-connection Daemon";
> +          after = [ "network.target" "sshd-keygen.service" ];
> +          wants = [ "sshd-keygen.service" ];
> +          stopIfChanged = false;
> +          path = [ cfg.package ];
> +          environment.LD_LIBRARY_PATH = nssModulesPath;
> +
> +          serviceConfig = {

it should, yes
