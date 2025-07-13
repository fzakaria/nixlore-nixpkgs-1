From: "A1ca7raz" <A1ca7raz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sillytavern: add it
Date: Sun, 13 Jul 2025 09:07:33 +0000
Message-ID: <418452.rc2203248105@nixpkgs.nixlore.dev>
In-Reply-To: <418452.patch.f0303c62efbe@nixpkgs.nixlore.dev>
References: <418452@nixpkgs.nixlore.dev> <418452.patch.f0303c62efbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418452#discussion_r2203248105
X-GitHub-Login: A1ca7raz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sillytavern.nix b/nixos/modules/services/web-apps/sillytavern.nix
> @@ -0,0 +1,157 @@
> [...]
> +    };
> +
> +    users.groups.${cfg.group} = lib.mkIf (cfg.group == defaultGroup) { };
> +
> +    systemd.tmpfiles.settings.sillytavern."/var/lib/sillytavern/data".d = {
> +      mode = "0700";
> +      inherit (cfg) user group;
> +    };

Automatically create extensionDir
```
systemd.tmpfiles.settings.sillytavern."/var/lib/sillytavern/extensions".d = {
  mode = "0700";
  inherit (cfg) user group;
};
```
