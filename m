From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paisa: init at 0.7.3
Date: Tue, 01 Jul 2025 16:09:40 +0000
Message-ID: <421235.rc2178012677@nixpkgs.nixlore.dev>
In-Reply-To: <421235.patch.a5531469e5d8@nixpkgs.nixlore.dev>
References: <421235@nixpkgs.nixlore.dev> <421235.patch.a5531469e5d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421235#discussion_r2178012677
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/paisa.nix b/nixos/tests/paisa.nix
> @@ -0,0 +1,23 @@
> [...]
> +  name = "paisa";
> +  nodes.machine =
> +    { pkgs, ... }:
> +    {
> +      systemd.services.paisa = {
> +        description = "Paisa";
> +        wantedBy = [ "multi-user.target" ];
> +        serviceConfig.ExecStart = "${pkgs.paisa}/bin/paisa serve";

```suggestion
        serviceConfig.ExecStart = "${lib.getExe pkgs.paisa} serve";
```
nit
