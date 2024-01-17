From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: 0.3.7 -> 1.1.0, add module & test
Date: Wed, 17 Jan 2024 00:19:58 +0000
Message-ID: <264593.rc1454245566@nixpkgs.nixlore.dev>
In-Reply-To: <264593.rc1454044882@nixpkgs.nixlore.dev>
References: <264593@nixpkgs.nixlore.dev> <264593.rc1454044882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264593#discussion_r1454245566
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/ntpd-rs.nix b/nixos/modules/services/networking/ntp/ntpd-rs.nix
> @@ -0,0 +1,89 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = !config.services.timesyncd.enable;

This is a general problem with all NTP implementations (like ntpd or openntpd). I've kept it out of this PR to not delay merging this module any further. We only check for conflicts with the default NTP server in NixOS, which is systemd-timesyncd. In other cases the user should know what she's doing. Someone needs to comes up with a proper solution.
