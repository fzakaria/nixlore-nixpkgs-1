From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: 0.3.7 -> 1.1.0, add module & test
Date: Sun, 03 Dec 2023 12:07:51 +0000
Message-ID: <264593.rc1413065745@nixpkgs.nixlore.dev>
In-Reply-To: <264593.patch.9707745cf8af@nixpkgs.nixlore.dev>
References: <264593@nixpkgs.nixlore.dev> <264593.patch.9707745cf8af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264593#discussion_r1413065745
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/ntpd-rs.nix b/nixos/modules/services/networking/ntp/ntpd-rs.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +    systemd.services.ntpd-rs = {
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        User = "";
> +        Group = "";
> +        DynamicUser = true;
> +        ExecStart = [ "" "${pkgs.ntpd-rs}/bin/ntp-daemon --config=${configFile}" ];

1. Do we need that empty string here? edit: I get it now
2. Instead of `${pkgs.ntpd-rs}/bin/` you could do `${lib.makeBinPath [ ntpd-rs ]}`
   Or set meta.mainProgram inside `ntpd-rs` and use `${lib.getExe ntpd-rs}` - I think ntp-daemon would be a good candidate for that.
