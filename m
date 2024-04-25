From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] filebrowser: 2.23.0 -> 2.28.0, add service module
Date: Thu, 25 Apr 2024 20:42:57 +0000
Message-ID: <289750.rc1580101541@nixpkgs.nixlore.dev>
In-Reply-To: <289750.patch.eb40383d2637@nixpkgs.nixlore.dev>
References: <289750@nixpkgs.nixlore.dev> <289750.patch.eb40383d2637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289750#discussion_r1580101541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/filebrowser.nix b/nixos/modules/services/web-apps/filebrowser.nix
> @@ -0,0 +1,181 @@
> [...]
> +    assert cfg.user != "filebrowser" -> cfg.group != "filebrowser";
> +    cfg.user == "filebrowser";
> +  enableTls =
> +    assert cfg.tlsCertificate != null -> cfg.tlsCertificateKey != null;
> +    cfg.tlsCertificate != null;
> +
> +  configFile = pkgs.writeText "filebrowser-config.json" (generators.toJSON {} ({
> +      database = "/var/lib/filebrowser/filebrowser.db";

We use 2 spaces to intend nix code

```suggestion
    database = "/var/lib/filebrowser/filebrowser.db";
```
