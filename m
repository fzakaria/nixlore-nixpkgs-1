From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Mon, 10 Jun 2024 21:18:22 +0000
Message-ID: <279011.rc1633839695@nixpkgs.nixlore.dev>
In-Reply-To: <279011.patch.f5e44554c4ef@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.patch.f5e44554c4ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1633839695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
> @@ -0,0 +1,253 @@
> [...]
> +          ${lib.concatMapStringsSep "\n" (p: "ln -sf ${p} plugins/") cfg.plugins}
> +        '';
> +
> +        serviceConfig = {
> +          ExecStart = "${lib.getExe cfg.package} start";
> +          StateDirectory = cfg.user;
> +          WorkingDirectory = "/var/lib/${cfg.user}";
> +          LogsDirectory = cfg.user;

```suggestion
          StateDirectory = "gancio";
          WorkingDirectory = "/var/lib/gancio";
          LogsDirectory = "gancio";
```
