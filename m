From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] systemd: make systemd-ssh-generator work
Date: Fri, 14 Mar 2025 15:51:54 +0000
Message-ID: <372979.rc1995818607@nixpkgs.nixlore.dev>
In-Reply-To: <372979.patch.0ea1aedc4d43@nixpkgs.nixlore.dev>
References: <372979@nixpkgs.nixlore.dev> <372979.patch.0ea1aedc4d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372979#discussion_r1995818607
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -633,14 +576,80 @@ in
> [...]
> +          stopIfChanged = false;
> +          path = [ cfg.package ];
> +          environment.LD_LIBRARY_PATH = nssModulesPath;
> +
> +          serviceConfig = {
> +            ExecStart = lib.concatStringsSep " " [
> +              "-${lib.getExe' cfg.package "sshd"}"
> +              "-i"

https://linux.die.net/man/8/sshd:

> `-i` Specifies that sshd is being run from inetd(8). sshd is normally not run from inetd because it needs to generate the server key before it can respond to the client, and this may take tens of seconds. Clients would have to wait too long if the key was regenerated every time. However, with small key sizes (e.g. 512) using sshd from inetd may be feasible. 

This documentation makes me confused. I'm assuming socket activation is `inetd`-like, and this is the flag that's different. However the rest (about waiting too long, generating keys) is odd.
