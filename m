From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/godns: init module
Date: Mon, 16 Dec 2024 20:22:06 +0000
Message-ID: <348290.rc1887540338@nixpkgs.nixlore.dev>
In-Reply-To: <348290.patch.a890891acc04@nixpkgs.nixlore.dev>
References: <348290@nixpkgs.nixlore.dev> <348290.patch.a890891acc04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348290#discussion_r1887540338
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/godns.nix b/nixos/modules/services/networking/godns.nix
> @@ -0,0 +1,87 @@
> [...]
> +    systemd.services.godns = {
> +      description = "GoDNS service";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      serviceConfig = {
> +        ExecStart = "${lib.getExe cfg.package} -c ${configFile}";
> +        Restart = "always";
> +        KillMode = "process";

What's wrong with the default `KillMode`?
> Note that it is not recommended to set KillMode= to process or even none, as this allows processes to escape the service manager's lifecycle and resource management, and to remain running even while their service is considered stopped and is assumed to not consume any resources.

https://www.freedesktop.org/software/systemd/man/latest/systemd.kill.html#KillMode=
