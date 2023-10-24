From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Replace simple activationScripts
Date: Tue, 24 Oct 2023 22:52:17 +0000
Message-ID: <263203.rc1370904798@nixpkgs.nixlore.dev>
In-Reply-To: <263203.rc1370859468@nixpkgs.nixlore.dev>
References: <263203@nixpkgs.nixlore.dev> <263203.rc1370859468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263203#discussion_r1370904798
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/stargazer.nix b/nixos/modules/services/web-servers/stargazer.nix
> @@ -204,11 +204,9 @@ in
> [...]
>      # Create default cert store
> -    system.activationScripts.makeStargazerCertDir =
> -      lib.optionalAttrs (cfg.store == /var/lib/gemini/certs) ''
> -        mkdir -p /var/lib/gemini/certs
> -        chown -R ${cfg.user}:${cfg.group} /var/lib/gemini/certs
> -      '';
> +    systemd.tmpfiles.rules = [
> +      ''d /var/lib/gemini/certs - "${cfg.user}" "${cfg.group}" -''

Oh right I missed the condition. Readded it. tmpfiles is a poorly chosen name because it can create any file and that's what we are doing here. There is no automatic cleanup.
