From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/scx: init module
Date: Wed, 30 Oct 2024 15:10:08 +0000
Message-ID: <352300.rc1822840223@nixpkgs.nixlore.dev>
In-Reply-To: <352300.rc1822819612@nixpkgs.nixlore.dev>
References: <352300@nixpkgs.nixlore.dev> <352300.rc1822819612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352300#discussion_r1822840223
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx.nix b/nixos/modules/services/scheduling/scx.nix
> @@ -0,0 +1,109 @@
> [...]
> +        Type = "simple";
> +        User = "root";
> +        ExecStart = "${lib.getExe' cfg.package cfg.scheduler} ${lib.concatStringsSep " " cfg.extraArgs}";
> +        Restart = "on-failure";
> +        StandardError = "journal";
> +      };
> +
> +      wantedBy = [ "graphical.target" ];

Sure, I based this off https://github.com/sched-ext/scx/blob/main/services/systemd/scx.service where it was like that.
