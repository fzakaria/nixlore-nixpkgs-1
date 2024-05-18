From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: 0.6.0 -> 0.8.0; rocksdb_8_11: init at 8.11.4
Date: Sat, 18 May 2024 13:47:52 +0000
Message-ID: <304812.rc1605792906@nixpkgs.nixlore.dev>
In-Reply-To: <304812.patch.1f4329cde6c6@nixpkgs.nixlore.dev>
References: <304812@nixpkgs.nixlore.dev> <304812.patch.1f4329cde6c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304812#discussion_r1605792906
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
> @@ -7,11 +7,28 @@ let
>    configFormat = pkgs.formats.toml { };
>    configFile = configFormat.generate "stalwart-mail.toml" cfg.settings;
>    dataDir = "/var/lib/stalwart-mail";
> +  stalwartGreaterOrEqualThan = versionAtLeast cfg.package.version;

```suggestion
  stalwartAtLeast = versionAtLeast cfg.package.version;
```
lets name this like the function
