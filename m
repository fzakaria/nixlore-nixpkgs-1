From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acpid: refactor and add initrd support
Date: Tue, 09 Jan 2024 21:43:26 +0000
Message-ID: <277898.rc1446647049@nixpkgs.nixlore.dev>
In-Reply-To: <277898.patch.91654aa90672@nixpkgs.nixlore.dev>
References: <277898@nixpkgs.nixlore.dev> <277898.patch.91654aa90672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277898#discussion_r1446647049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/acpid.nix b/nixos/modules/services/hardware/acpid.nix
> @@ -3,153 +3,189 @@
> [...]
>  
> -      wantedBy = [ "multi-user.target" ];
> +      # Acpid requires /var/run to exist but dosen't create it, and no systemd service seems to create it either.
> +      # Note this is only a problem for stage1.
> +      script = ''
> +        ln -s /run /var/run || true
> +
> +        ${cfg.package}/bin/acpid \

```suggestion
        ${lib.getExe cfg.package} \
```
