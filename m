From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/buffyboard: init
Date: Mon, 25 Nov 2024 21:02:16 +0000
Message-ID: <358941.rc1857341734@nixpkgs.nixlore.dev>
In-Reply-To: <358941.patch.900bd0d8e620@nixpkgs.nixlore.dev>
References: <358941@nixpkgs.nixlore.dev> <358941.patch.900bd0d8e620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358941#discussion_r1857341734
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/buffyboard.nix b/nixos/modules/services/hardware/buffyboard.nix
> @@ -0,0 +1,122 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    systemd.packages = [ cfg.package ];
> +    systemd.services.buffyboard = {
> +      # upstream provides the service (including systemd hardening): we just configure it to start by default
> +      # and override ExecStart so as to optionally pass extra arguments
> +      serviceConfig.ExecStart = [
> +        "" # clear default ExecStart
> +        (lib.escapeShellArgs ([ (lib.getExe' cfg.package "buffyboard") ] ++ cfg.extraFlags))

```suggestion
        (utils.escapeSystemdExecArgs ([ (lib.getExe' cfg.package "buffyboard") ] ++ cfg.extraFlags))
```
This should be more appropriate.
