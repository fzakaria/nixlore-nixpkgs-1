From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: 0.3.7 -> 1.1.0, add module & test
Date: Wed, 01 Nov 2023 15:11:09 +0000
Message-ID: <264593.rc1378931692@nixpkgs.nixlore.dev>
In-Reply-To: <264593.rc1378286295@nixpkgs.nixlore.dev>
References: <264593@nixpkgs.nixlore.dev> <264593.rc1378286295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264593#discussion_r1378931692
X-GitHub-Login: fpletz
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

That was indeed a typo. They are executable upstream though, so I wanted to remove the executable bit.
