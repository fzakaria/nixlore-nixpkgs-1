From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hot-resize: init
Date: Tue, 10 Dec 2024 10:51:32 +0000
Message-ID: <357523.rc1877866275@nixpkgs.nixlore.dev>
In-Reply-To: <357523.patch.63f92758b14a@nixpkgs.nixlore.dev>
References: <357523@nixpkgs.nixlore.dev> <357523.patch.63f92758b14a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357523#discussion_r1877866275
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/hot-resize.nix b/nixos/modules/services/system/hot-resize.nix
> @@ -0,0 +1,83 @@
> [...]
> +      description = "Hot resize service for filesystems";
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        Type = "oneshot";
> +        RemainAfterExit = false;
> +        ExecStart = pkgs.writeShellScript "resize-fs" ''
> +          ${pkgs.parted}/bin/partprobe

```suggestion
          ${ilb.getExe' pkgs.parted "partprobe"}
```
