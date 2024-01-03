From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frp: use toml configFile
Date: Wed, 03 Jan 2024 23:01:49 +0000
Message-ID: <274418.rc1441068626@nixpkgs.nixlore.dev>
In-Reply-To: <274418.patch.8b5644684e27@nixpkgs.nixlore.dev>
References: <274418@nixpkgs.nixlore.dev> <274418.patch.8b5644684e27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274418#discussion_r1441068626
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -56,6 +56,12 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - Invidious has changed its default database username from `kemal` to `invidious`. Setups involving an externally provisioned database (i.e. `services.invidious.database.createLocally == false`) should adjust their configuration accordingly. The old `kemal` user will not be removed automatically even when the database is provisioned automatically.(https://github.com/NixOS/nixpkgs/pull/265857)
>  
> +- `services.frp.settings` now generates the frp configuration file in TOML format as recommended by upstream, instead of the legacy INI format. This has also introduced other changes in the configutation file structure and options.
> +  - The `setttings.common` section in the configuration is no longer valid and all the options form inside it now goes directly under `settings`.

A few typos. Also consider adding a link on `recommended by upstream`, as people might be interested in these changes.

```suggestion
- `services.frp.settings` now generates the frp configuration file in TOML format as recommended by upstream, instead of the legacy INI format. This has also introduced other changes in the configuration file structure and options.
  - The `settings.common` section in the configuration is no longer valid and all the options form inside it now goes directly under `settings`.
```
