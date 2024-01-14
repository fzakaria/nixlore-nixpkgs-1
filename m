From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: 0.3.7 -> 1.1.0, add module & test
Date: Sun, 14 Jan 2024 13:52:32 +0000
Message-ID: <264593.rc1451737856@nixpkgs.nixlore.dev>
In-Reply-To: <264593.rc1413065745@nixpkgs.nixlore.dev>
References: <264593@nixpkgs.nixlore.dev> <264593.rc1413065745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264593#discussion_r1451737856
X-GitHub-Login: fpletz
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

I agree with using `lib.makeBinPath`. Not sure about what to set for `meta.mainProgram` since there is also `ntpd-ctl` which controls a running `ntp-daemon`.
