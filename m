From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Proftpd: init
Date: Thu, 13 Feb 2025 11:01:09 +0000
Message-ID: <379111.rc1954288016@nixpkgs.nixlore.dev>
In-Reply-To: <379111.rc1950992180@nixpkgs.nixlore.dev>
References: <379111@nixpkgs.nixlore.dev> <379111.rc1950992180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379111#discussion_r1954288016
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/proftpd.nix b/nixos/modules/services/networking/proftpd.nix
> @@ -0,0 +1,34 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.proftpd = {
> +      description = "Proftpd ftp server";
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/proftpd -c ${configFile}";
> +        User = "root";
> +        Group = "root";

Like many classic Unix daemons, proftpd drops privileges after startup anyways, see [Server Identitiy](http://www.proftpd.org/docs/howto/ConfigFile.html).
If proftpd still functions with the mentioned capabilities, that'd of course be preferable and might be worth a try. That's what nixpkgs already aimed for in similar cases like nginx (master user).
One important aspect here is that, in contrast to nginx, proftpd might want to run its sub processes under several user identities in parallel. proftpd has a *virtual host* feature, where it e.g. can be used as a single service that then provides access to several user's home directories. For this, the respective vhost obviously has to run with the user ID of the home directory's owner.
Which respective capabilities permit a non-privileged user to switch to other arbitrary user identities?
