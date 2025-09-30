From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postfix: modernize, cleanup
Date: Tue, 30 Sep 2025 14:58:45 +0000
Message-ID: <416840.rc2391928073@nixpkgs.nixlore.dev>
In-Reply-To: <416840.patch.7f52135a59b6@nixpkgs.nixlore.dev>
References: <416840@nixpkgs.nixlore.dev> <416840.patch.7f52135a59b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416840#discussion_r2391928073
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -1163,18 +1223,74 @@ in
> [...]
> +      "services.postfix.extraConfig was replaced by the structured freeform service.postfix.settings.main option."
> +    )
> +    (lib.mkRenamedOptionModule
> +      [ "services" "postfix" "networks" ]
> +      [ "services" "postfix" "settings" "main" "mynetworks" ]
> +    )
> +    (lib.mkRenamedOptionModule
> +      [ "services" "postfix" "networkStyle" ]

Hi, there's a mistake here.
```suggestion
      [ "services" "postfix" "networksStyle" ]
```
