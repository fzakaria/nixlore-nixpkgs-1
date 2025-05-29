From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Thu, 29 May 2025 10:11:40 +0000
Message-ID: <388463.rc2113639536@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2113639536
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -288,6 +395,28 @@ in
> [...]
> +        (if versionAtLeast config.system.stateVersion "25.11" then "dovecot" else "dovecot_2_3")
> +      ];
> +    };
> +
> +    settings.configVersion = mkOption {
> +      default =
> +        if versionAtLeast (majorMinor cfg.package.version) "2.4" then cfg.package.version else null;
> +      defaultText = lib.literalMD "Dovecot configuration version, usually the same as the [{option}`package`](#opt-services.dovecot2.package)'s version";


I think it's confusing to say a default is "usually" something.

By definition, the default **is** `package.version`, unless that version is older than 2.4...

Maybe you could clarify this nuance by saying something like:

```suggestion
      defaultText = lib.literalMD "Dovecot [{option}`package`](#opt-services.dovecot2.package)'s version, or `null` when older than 2.4";
```

?
