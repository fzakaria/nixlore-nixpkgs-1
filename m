From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] urlview: drop
Date: Sat, 16 Dec 2023 16:25:48 +0000
Message-ID: <274280.rc1428853698@nixpkgs.nixlore.dev>
In-Reply-To: <274280.patch.3abaf0af0636@nixpkgs.nixlore.dev>
References: <274280@nixpkgs.nixlore.dev> <274280.patch.3abaf0af0636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274280#discussion_r1428853698
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -963,6 +963,10 @@ mapAliases ({
>    unifi-poller = unpoller; # Added 2022-11-24
>    unifiStable = unifi6; # Added 2020-12-28
>    untrunc = untrunc-anthwlock; # Added 2021-02-01
> +  urlview = throw ''
> +    'urlview' has been dropped because it's unmaintained.
> +    Consider switching to an alternative such as `pkgs.extract_url` or `pkgs.urlscan`.
> +  ''; # Added 2023-12-14

```suggestion
  urlview = throw "'urlview' has been dropped because it's unmaintained. Consider switching to an alternative such as `pkgs.extract_url` or `pkgs.urlscan`."; # Added 2023-12-14
```
no idea if that would break the scripts scanning this file, so better safe than sorry
