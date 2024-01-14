From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: 0.3.7 -> 1.1.0, add module & test
Date: Sun, 14 Jan 2024 16:06:07 +0000
Message-ID: <264593.rc1451759642@nixpkgs.nixlore.dev>
In-Reply-To: <264593.patch.a39d50f8b3a2@nixpkgs.nixlore.dev>
References: <264593@nixpkgs.nixlore.dev> <264593.patch.a39d50f8b3a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264593#discussion_r1451759642
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ntpd-rs/default.nix b/pkgs/tools/networking/ntpd-rs/default.nix
> @@ -1,39 +1,51 @@
> [...]
> -    install -vDt $out/lib/systemd/system pkg/common/ntpd-rs.service
> -
> -    for testprog in demobilize-server rate-limit-server nts-ke nts-ke-server peer-state simple-daemon; do
> -      moveToOutput bin/$testprog "$tests"
> -    done
> +    install -Dm444 -t $out/lib/systemd/system docs/examples/conf/{ntpd-rs,ntpd-rs-metrics}.service
> +    install -Dt $man/share/man/man5 docs/precompiled/man/ntp.toml.5
> +    install -Dt $man/share/man/man8 docs/precompiled/man/{ntp-ctl,ntp-daemon,ntp-metrics-exporter}.8

```suggestion
    installManPage docs/precompiled/man/{ntp.toml.5,ntp-ctl.8,ntp-daemon.8,ntp-metrics-exporter.8}
```
