From: "Jamalam360" <Jamalam360@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/reposilite: init module
Date: Sun, 22 Sep 2024 07:23:34 +0000
Message-ID: <340558.rc1769952998@nixpkgs.nixlore.dev>
In-Reply-To: <340558.rc1769672191@nixpkgs.nixlore.dev>
References: <340558@nixpkgs.nixlore.dev> <340558.rc1769672191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340558#discussion_r1769952998
X-GitHub-Login: Jamalam360
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/reposilite.nix b/nixos/modules/services/web-apps/reposilite.nix
> @@ -0,0 +1,253 @@
> [...]
> +
> +      serviceConfig = {
> +        ExecStart =
> +          let
> +            config-cdn = settingsFormat.generate "reposilite.cdn" cfg.settings;
> +            tokens = lib.concatStringsSep " " (map (t: "--token ${t}") cfg.tokens);
> +          in
> +          "${getExe cfg.package} --local-configuration ${config-cdn} --local-configuration-mode none --working-directory /var/lib/reposilite ${tokens}";

Generally, you tend to provide a token via the `--token` flag once on the first run, and from then on you generate them in the web ui. 

I'm not even sure managing them through Nix makes sense, thinking about it. Removing a token from the Nix options wouldn't delete it. Need to think about the best way to have the user provide an initial token...
