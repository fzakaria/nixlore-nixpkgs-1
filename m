From: "sand4rt" <sand4rt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/rustical: init module
Date: Mon, 16 Feb 2026 00:03:41 +0000
Message-ID: <424188.rc2810165660@nixpkgs.nixlore.dev>
In-Reply-To: <424188.patch.9c45cbc4e1be@nixpkgs.nixlore.dev>
References: <424188@nixpkgs.nixlore.dev> <424188.patch.9c45cbc4e1be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424188#discussion_r2810165660
X-GitHub-Login: sand4rt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rustical.nix b/nixos/modules/services/networking/rustical.nix
> @@ -0,0 +1,171 @@
> [...]
> +      services.rustical = {
> +        description = "A CalDAV/CardDAV server";
> +        after = [ "network.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +        environment = cfg.environment;
> +        serviceConfig = {
> +          Type = "simple";
> +          ExecStart = "${getExe cfg.package} --config-file ${settingsFormat.generate "config.toml" cfg.settings}";

```suggestion
          ExecStart = "${getExe cfg.package}";
```

I think it makes more sense to generate the config file at `/etc/rustical/config.toml`, since that’s seems to be the default location rustical expects it.

Right now the rustical CLI is broken:

Running: `rustical principals list` fails with: `Error: missing field data_store`

Even this fails: `rustical --config-file /nix/store/xd9zwfwwr6migg0j4w2kvda1z9c7182s-config.toml principals list` fails with: `Error: missing field data_store`

While this did work:

`cp /nix/store/xd9zwfwwr6migg0j4w2kvda1z9c7182s-config.toml /etc/rustical/config.toml`

`rustical principals list`
