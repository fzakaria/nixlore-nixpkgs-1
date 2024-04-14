From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ydotool: refactor ; nixos/ydotool: init module & nixosTest
Date: Sun, 14 Apr 2024 08:42:39 +0000
Message-ID: <303745.rc1564565521@nixpkgs.nixlore.dev>
In-Reply-To: <303745.patch.73d91cdd70bf@nixpkgs.nixlore.dev>
References: <303745@nixpkgs.nixlore.dev> <303745.patch.73d91cdd70bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303745#discussion_r1564565521
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ydotool.nix b/nixos/modules/programs/ydotool.nix
> @@ -0,0 +1,87 @@
> [...]
> +      description = "ydotoold - backend for ydotool";
> +      wantedBy = [ "multi-user.target" ];
> +      partOf = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Group = "ydotool";
> +        RuntimeDirectory = "ydotoold";
> +        RuntimeDirectoryMode = "0750";
> +        ExecStart = "${pkgs.ydotool}/bin/ydotoold --socket-path=/run/ydotoold/socket --socket-perm=0660";

```suggestion
        ExecStart = "${lib.getExe' pkgs.ydotool "ydotoold"} --socket-path=/run/ydotoold/socket --socket-perm=0660";
```
