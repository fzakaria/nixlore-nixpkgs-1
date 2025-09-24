From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Wed, 24 Sep 2025 16:05:05 +0000
Message-ID: <388939.rc2376307119@nixpkgs.nixlore.dev>
In-Reply-To: <388939.rc2373159963@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.rc2373159963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2376307119
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postal.nix b/nixos/modules/services/mail/postal.nix
> @@ -0,0 +1,537 @@
> [...]
> +      cfg.settings.smtp_server.default_port
> +    ];
> +
> +    systemd.tmpfiles.settings."10-postal"."/run/postal".d = {
> +      mode = "0750";
> +      user = cfg.user;
> +      group = config.users.users.${cfg.user}.group;
> +    };

Done, thanks! https://github.com/NixOS/nixpkgs/pull/388939/commits/28e101971498bf66d9d50856cee87a32263bc70d
