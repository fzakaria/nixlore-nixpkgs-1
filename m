From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zswap: init module
Date: Thu, 24 Apr 2025 06:51:07 +0000
Message-ID: <401335.rc2057670485@nixpkgs.nixlore.dev>
In-Reply-To: <401335.patch.b95f57c70e7b@nixpkgs.nixlore.dev>
References: <401335@nixpkgs.nixlore.dev> <401335.patch.b95f57c70e7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401335#discussion_r2057670485
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/zswap.nix b/nixos/modules/config/zswap.nix
> @@ -0,0 +1,120 @@
> [...]
> +    # systemd service to configure zswap parameters dynamically
> +    systemd.services.zswap-activate = lib.mkIf cfg.enable {
> +      description = "Configure zswap parameters via sysfs";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "local-fs.target" ];
> +      serviceConfig = {
> +        Type = "oneshot";
> +        ExecStart = "${pkgs.writeShellScript "zswap-enable" ''

```suggestion
      serviceConfig.Type = "oneshot";
      script = ''
```
`script`, which is a (roughly speaking) wrapper for `serviceConfig.ExecStart = writeShellScript`, already exist
