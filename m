From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prowlarr: expose configuration of data directory
Date: Sat, 12 Oct 2024 21:54:12 +0000
Message-ID: <302919.rc1797782217@nixpkgs.nixlore.dev>
In-Reply-To: <302919.patch.1cf88e68bd10@nixpkgs.nixlore.dev>
References: <302919@nixpkgs.nixlore.dev> <302919.patch.1cf88e68bd10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302919#discussion_r1797782217
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/prowlarr.nix b/nixos/modules/services/misc/prowlarr.nix
> @@ -31,7 +37,7 @@ in
>          Type = "simple";
>          DynamicUser = true;
>          StateDirectory = "prowlarr";

Systemd probaly doesn't need to create a state directory if the data dir is not the default.

```suggestion
        StateDirectory = lib.mkIf (cfg.dataDir == "/var/lib/prowlarr"") "prowlarr";
```
