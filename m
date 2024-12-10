From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hot-resize: init
Date: Tue, 10 Dec 2024 12:29:34 +0000
Message-ID: <357523.rc1878011622@nixpkgs.nixlore.dev>
In-Reply-To: <357523.rc1877866275@nixpkgs.nixlore.dev>
References: <357523@nixpkgs.nixlore.dev> <357523.rc1877866275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357523#discussion_r1878011622
X-GitHub-Login: liberodark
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

Interesting
