From: "tripleo1" <tripleo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/reposilite: init module
Date: Mon, 18 Nov 2024 13:48:47 +0000
Message-ID: <340558.rc1846621272@nixpkgs.nixlore.dev>
In-Reply-To: <340558.patch.6460e720edfe@nixpkgs.nixlore.dev>
References: <340558@nixpkgs.nixlore.dev> <340558.patch.6460e720edfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340558#discussion_r1846621272
X-GitHub-Login: tripleo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/reposilite.nix b/nixos/modules/services/web-apps/reposilite.nix
> @@ -0,0 +1,241 @@
> [...]
> +
> +      serviceConfig = {
> +        ExecStart =
> +          let
> +            config-cdn = settingsFormat.generate "reposilite.cdn" cfg.settings;
> +          in
> +          "${getExe cfg.package} --local-configuration ${config-cdn} --local-configuration-mode none --working-directory /var/lib/reposilite";
> +        WorkingDirectory = "/var/lib/reposilite";

Should this not be configurable?
