From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: make db_path option writeable
Date: Tue, 20 May 2025 18:31:44 +0000
Message-ID: <407768.rc2098626762@nixpkgs.nixlore.dev>
In-Reply-To: <407768.rc2095931513@nixpkgs.nixlore.dev>
References: <407768@nixpkgs.nixlore.dev> <407768.rc2095931513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407768#discussion_r2098626762
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -282,9 +282,19 @@ in
> [...]
> -            description = "Path to Kanidm database.";
> +            description = ''
> +              Path to Kanidm database.
> +
> +              ::: {.warning
> +              Please note that while it is now possible to modify this option, extra care
> +              must be taken due to hardening options set on the primary kanidm daemon.
> +              It is recommended to avoid putting the database in a folder with

This is based on my experience using the env to override - it's been a while so I could well be wrong, but I believe a separate folder is necessary since due to the way systemd logic/module logic works it would become readonly.
