From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dsnet: init at 0.8.1, nixos/dsnet: init
Date: Sun, 01 Jun 2025 18:33:09 +0000
Message-ID: <408421.rc2119415407@nixpkgs.nixlore.dev>
In-Reply-To: <408421.patch.eb01e02bd5c9@nixpkgs.nixlore.dev>
References: <408421@nixpkgs.nixlore.dev> <408421.patch.eb01e02bd5c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408421#discussion_r2119415407
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dsnet.nix b/nixos/modules/services/networking/dsnet.nix
> @@ -0,0 +1,366 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      preStart = ''
> +        test ! -f /etc/dsnetconfig.json && ${cfg.package}/bin/dsnet init
> +        cat ${patchFile} | ${cfg.package}/bin/dsnet patch
> +      '';
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/dsnet up";
> +        ExecStop = "${cfg.package}/bin/dsnet down";

```suggestion
        ExecStart = "${lib.getExe cfg.package} up";
        ExecStop = "${lib.getExe cfg.package} down";
```
This is only possible if the `meta.mainProgram` is set.
