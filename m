From: "Dev380" <Dev380@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nohang: init at 0.2.0, nixos/nohang: init
Date: Fri, 30 May 2025 20:35:37 +0000
Message-ID: <409254.rc2116601437@nixpkgs.nixlore.dev>
In-Reply-To: <409254.rc2115283576@nixpkgs.nixlore.dev>
References: <409254@nixpkgs.nixlore.dev> <409254.rc2115283576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409254#discussion_r2116601437
X-GitHub-Login: Dev380
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nohang.nix b/nixos/modules/services/system/nohang.nix
> @@ -0,0 +1,105 @@
> [...]
> +        Slice = "hostcritical.slice";
> +        SyslogIdentifier =
> +          if cfg.config == "basic" then
> +            "nohang"
> +          else if cfg.config == "desktop" then
> +            "nohang-desktop"
> +          else
> +            "nohang-custom-config";

Yes I just copied the 2 default configs from upstream: [nohang-desktop.service](https://github.com/hakavlad/nohang/blob/master/systemd/nohang-desktop.service.in) and [nohang.service](https://github.com/hakavlad/nohang/blob/master/systemd/nohang.service.in), and the README says
> nohang-desktop.conf provides default settings optimized for desktop usage.

so I assumed that's meant to be the default
