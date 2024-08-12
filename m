From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rustdesk: add headless mode support
Date: Mon, 12 Aug 2024 09:44:40 +0000
Message-ID: <328862.rc1713449085@nixpkgs.nixlore.dev>
In-Reply-To: <328862.patch.9198477a8c26@nixpkgs.nixlore.dev>
References: <328862@nixpkgs.nixlore.dev> <328862.patch.9198477a8c26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328862#discussion_r1713449085
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -356,7 +356,7 @@ in
>        rstudio-server = 324;
>        localtimed = 325;
>        automatic-timezoned = 326;
> -

Please don't insert any more users into this file and use the automatic UID/GID allocation using:
```
users.users.rustdesk = {
  isSystemUser = true;
  group = "rustdesk";
  description = "Rustdesk service user";
};
```

and a matching group definition
