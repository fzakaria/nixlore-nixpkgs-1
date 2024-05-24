From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/healthchecks: add settingsFile option
Date: Fri, 24 May 2024 07:15:51 +0000
Message-ID: <314173.rc1612973758@nixpkgs.nixlore.dev>
In-Reply-To: <314173.patch.7826b9f24ece@nixpkgs.nixlore.dev>
References: <314173@nixpkgs.nixlore.dev> <314173.patch.7826b9f24ece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314173#discussion_r1612973758
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -89,6 +90,17 @@ in
> [...]
> +      type = types.nullOr types.path;
> +      default = null;
> +      description = ''
> +        Environment variables which are read by healthchecks `(local)_settings.py`.
> +
> +        See <https://healthchecks.io/docs/self_hosted_configuration/>
> +        for a full documentation of settings.
> +      '';

Add information that in the event of same environment variables defined both in `settingsFile` and `settings`, the settings defined in `settingsFile` have priority. Copy the description of `settings` through `opt.settings.description` to avoid duplicate description


```suggestion
      description = opt.settings.description;
```
