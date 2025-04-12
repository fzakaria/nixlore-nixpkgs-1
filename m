From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postsrsd: 1.12 -> 2.0.10 + corresponding service changes
Date: Sat, 12 Apr 2025 17:45:26 +0000
Message-ID: <397316.rc2040707600@nixpkgs.nixlore.dev>
In-Reply-To: <397316.rc2040689554@nixpkgs.nixlore.dev>
References: <397316@nixpkgs.nixlore.dev> <397316.rc2040689554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397316#discussion_r2040707600
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -107,29 +90,42 @@ in
> [...]
> 
>        serviceConfig = {
> -        ExecStart = ''${pkgs.postsrsd}/sbin/postsrsd "-s${cfg.secretsFile}" "-d${cfg.domain}" -a${cfg.separator} -f${toString cfg.forwardPort} -r${toString cfg.reversePort} -t${toString cfg.timeout} "-X${lib.concatStringsSep "," cfg.excludeDomains}"'';
> +        ExecStart = "${lib.getExe pkgs.postsrsd} -C ${configFile}";
>          User = cfg.user;
>          Group = cfg.group;
>          PermissionsStartOnly = true;
> +        RuntimeDirectory = runtimeDirectoryName;

Marking resolved as per the conversation over here: https://github.com/NixOS/nixpkgs/pull/397316/files#r2040689526
