From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Proftpd: init
Date: Fri, 14 Feb 2025 08:35:27 +0000
Message-ID: <379111.rc1955746537@nixpkgs.nixlore.dev>
In-Reply-To: <379111.rc1950992180@nixpkgs.nixlore.dev>
References: <379111@nixpkgs.nixlore.dev> <379111.rc1950992180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379111#discussion_r1955746537
X-GitHub-Login: Ma27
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

Yeah, the security section in the manual claims that this would cause a few more problems.

I must say I'm not too happy about giving `root` here [given past CVEs](https://cve.mitre.org/cgi-bin/cvekey.cgi?keyword=proftpd), but given upstream recommends against non-root[1] and you should only use (S)FTP(S) in 2025 only if you have absolutely no other choice, I'm OK with that.

[1] http://www.proftpd.org/docs/faq/linked/faq-ch6.html
