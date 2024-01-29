From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] handheld-daemon: init at 1.1.0
Date: Mon, 29 Jan 2024 19:50:03 +0000
Message-ID: <277661.rc1470123008@nixpkgs.nixlore.dev>
In-Reply-To: <277661.patch.b960a217bd35@nixpkgs.nixlore.dev>
References: <277661@nixpkgs.nixlore.dev> <277661.patch.b960a217bd35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277661#discussion_r1470123008
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/handheld-daemon.nix b/nixos/modules/services/hardware/handheld-daemon.nix
> @@ -0,0 +1,44 @@
> [...]
> +      description = "Handheld Daemon";
> +
> +      wantedBy = [ "multi-user.target" ];
> +
> +      restartIfChanged = true;
> +
> +      serviceConfig = {
> +        ExecStart = "${ cfg.package }/bin/hhd --user ${ cfg.user }";

```suggestion
        ExecStart = "${lib.getExe cfg.package} --user ${cfg.user}";
```
