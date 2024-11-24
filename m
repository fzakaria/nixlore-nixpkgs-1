From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traccar: init at 6.5
Date: Sun, 24 Nov 2024 20:59:25 +0000
Message-ID: <354732.rc1855534674@nixpkgs.nixlore.dev>
In-Reply-To: <354732.rc1853853162@nixpkgs.nixlore.dev>
References: <354732@nixpkgs.nixlore.dev> <354732.rc1853853162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354732#discussion_r1855534674
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/traccar.nix b/nixos/modules/services/monitoring/traccar.nix
> @@ -0,0 +1,126 @@
> [...]
> +            -o ${configFilePath}
> +          umask $old_umask
> +        '';
> +
> +        serviceConfig = {
> +          DynamicUser = true;
> +          EnvironmentFile = cfg.environmentFile;
> +          ExecStart = "${pkgs.openjdk}/bin/java -jar ${pkgs.traccar}/tracker-server.jar ${configFilePath}";

:+1:
