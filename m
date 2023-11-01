From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: 0.3.7 -> 1.1.0, add module & test
Date: Wed, 01 Nov 2023 00:42:38 +0000
Message-ID: <264593.rc1378286295@nixpkgs.nixlore.dev>
In-Reply-To: <264593.patch.a39d50f8b3a2@nixpkgs.nixlore.dev>
References: <264593@nixpkgs.nixlore.dev> <264593.patch.a39d50f8b3a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264593#discussion_r1378286295
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ntpd-rs/default.nix b/pkgs/tools/networking/ntpd-rs/default.nix
> @@ -5,36 +5,30 @@
> [...]
>  
>    postInstall = ''
> -    install -vDt $out/lib/systemd/system pkg/common/ntpd-rs.service
> -
> -    for testprog in demobilize-server rate-limit-server nts-ke nts-ke-server peer-state simple-daemon; do
> -      moveToOutput bin/$testprog "$tests"
> -    done
> +    install -vD -m0755 -t $out/lib/systemd/system docs/examples/conf/{ntpd-rs,ntpd-rs-metrics}.service

I see that the `-v` was copy pasted from the earlier install, but I don't think it's needed. Also, `.service` files are not executable, so they don't need that much permissions.

```suggestion
    install -Dm444 -t $out/lib/systemd/system docs/examples/conf/{ntpd-rs,ntpd-rs-metrics}.service
```
