From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Fri, 25 Apr 2025 09:12:57 +0000
Message-ID: <372170.rc2059868438@nixpkgs.nixlore.dev>
In-Reply-To: <372170.rc1941876900@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.rc1941876900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r2059868438
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/systemd/service.nix b/nixos/modules/system/service/systemd/service.nix
> @@ -0,0 +1,69 @@
> [...]
> +      # TODO description;
> +      wantedBy = lib.mkDefault [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = lib.mkDefault "simple";
> +        Restart = lib.mkDefault "always";
> +        RestartSec = lib.mkDefault "5";
> +        ExecStart = [
> +          (lib.escapeShellArgs ([ config.process.executable ] ++ config.process.args))

- Opened https://github.com/NixOS/nixpkgs/pull/401680,
  hope that's ok
