From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox: dedupe identically nativeMessageHosts packages
Date: Tue, 12 Nov 2024 16:08:11 +0000
Message-ID: <335253.rc1838373880@nixpkgs.nixlore.dev>
In-Reply-To: <335253.patch.18135de79a96@nixpkgs.nixlore.dev>
References: <335253@nixpkgs.nixlore.dev> <335253.patch.18135de79a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335253#discussion_r1838373880
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
> @@ -313,7 +313,7 @@ in
>              old.extraPrefsFiles or [ ]
>              ++ cfg.autoConfigFiles
>              ++ [ (pkgs.writeText "firefox-autoconfig.js" cfg.autoConfig) ];
> -          nativeMessagingHosts = old.nativeMessagingHosts or [ ] ++ cfg.nativeMessagingHosts.packages;
> +          nativeMessagingHosts = lib.unique(old.nativeMessagingHosts or [ ] ++ cfg.nativeMessagingHosts.packages);

```suggestion
          nativeMessagingHosts = lib.unique (old.nativeMessagingHosts or [ ] ++ cfg.nativeMessagingHosts.packages);
```
to please nixfmt
