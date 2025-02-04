From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Tue, 04 Feb 2025 20:49:15 +0000
Message-ID: <372170.rc1941876900@nixpkgs.nixlore.dev>
In-Reply-To: <372170.patch.b51a6c3531c6@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.patch.b51a6c3531c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r1941876900
X-GitHub-Login: arianvp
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

This should use `utils. escapeSystemdExecArgs` instead of `lib.escapeShellArgs` I think
