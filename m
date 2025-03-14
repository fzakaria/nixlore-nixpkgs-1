From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] systemd: make systemd-ssh-generator work
Date: Fri, 14 Mar 2025 15:54:42 +0000
Message-ID: <372979.rc1995826520@nixpkgs.nixlore.dev>
In-Reply-To: <372979.patch.0ea1aedc4d43@nixpkgs.nixlore.dev>
References: <372979@nixpkgs.nixlore.dev> <372979.patch.0ea1aedc4d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372979#discussion_r1995826520
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -633,14 +576,80 @@ in
> [...]
> +          path = [ cfg.package ];
> +          environment.LD_LIBRARY_PATH = nssModulesPath;
> +
> +          serviceConfig = {
> +            ExecStart = lib.concatStringsSep " " [
> +              "-${lib.getExe' cfg.package "sshd"}"
> +              "-i"
> +              "-D"

> `-D` When this option is specified, sshd will not detach and does not become a daemon. This allows easy monitoring of sshd.
