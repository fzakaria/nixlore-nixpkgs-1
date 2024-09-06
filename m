From: "YarekTyshchenko" <YarekTyshchenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cato-client: init at 5.2.1.1, nixos/cato-client: init
Date: Fri, 06 Sep 2024 09:26:38 +0000
Message-ID: <339533.rc1746808083@nixpkgs.nixlore.dev>
In-Reply-To: <339533.rc1746361806@nixpkgs.nixlore.dev>
References: <339533@nixpkgs.nixlore.dev> <339533.rc1746361806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339533#discussion_r1746808083
X-GitHub-Login: YarekTyshchenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cato/default.nix b/pkgs/applications/networking/cato/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    cd source
> +    runHook postUnpack
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir $out
> +    mv etc $out/etc

```
unpacked/
├── etc
│   └── ld.so.conf.d
│       └── cato-client.conf
├── lib
│   └── systemd
│       └── system
│           └── cato-client.service
└── usr
    ├── bin
    │   └── cato-sdp
    ├── lib
    │   └── cato
    │       ├── libwaapi.so -> libwaapi.so.4
    │       ├── libwaapi.so.4 -> libwaapi.so.4.3.2690.0
    │       ├── libwaapi.so.4.3.2690.0
    │       ├── libwacollector.so -> libwacollector.so.4
    │       ├── libwacollector.so.4 -> libwacollector.so.4.3.2690.0
    │       ├── libwacollector.so.4.3.2690.0
    │       ├── libwadeviceinfo.so -> libwadeviceinfo.so.4
    │       ├── libwadeviceinfo.so.4 -> libwadeviceinfo.so.4.3.2690.0
    │       ├── libwadeviceinfo.so.4.3.2690.0
    │       ├── libwaheap.so -> libwaheap.so.4
    │       ├── libwaheap.so.4
    │       ├── libwalocal.so -> libwalocal.so.4
    │       ├── libwalocal.so.4 -> libwalocal.so.4.3.2690.0
    │       ├── libwalocal.so.4.3.2690.0
    │       ├── libwaresource.so
    │       ├── libwautils.so -> libwautils.so.4
    │       ├── libwautils.so.4 -> libwautils.so.4.3.2690.0
    │       ├── libwautils.so.4.3.2690.0
    │       ├── license.cfg
    │       └── wadiagnose
    ├── local
    │   ├── lib
    │   └── share
    │       └── ca-certificates
    │           └── CatoNetworksTrustedRootCA.crt
    └── sbin
        └── cato-clientd

15 directories, 25 files
```

This is the contents of the deb. I think the client can download its own certificate on startup, so perhaps there's no need to copy usr/local, i'm not even sure if those paths (etc and usr/local) are available for it at runtime.
I'll do some more thinking, and look at the systemd config too. Thanks for your review
