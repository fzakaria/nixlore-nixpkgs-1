From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] netbird: unbreak `netbird-ui` build
Date: Wed, 19 Mar 2025 16:17:28 +0000
Message-ID: <390989.c2737258248@nixpkgs.nixlore.dev>
In-Reply-To: <390989@nixpkgs.nixlore.dev>
References: <390989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390989#issuecomment-2737258248
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using:

```nix
  nativeInstallCheckInputs = [
    writableTmpDirAsHomeHook
  ];

  doInstallCheck = true;
  installCheckPhase = ''
    ${placeholder "out"}/bin/netbird-ui version
  '';
```

Show the following:

```
netbird> ERRO[0000] failed to fetch version info: Get "https://pkgs.netbird.io/releases/latest/version": dial tcp: lookup pkgs.netbird.io on [::1]:53: read udp [::1]:49819->[::1]:53: read: connection refused 
netbird> 2025/03/19 16:14:28 systray error: failed to connect to DBus: exec: "dbus-launch": executable file not found in $PATH
netbird> ERRO[0001] get client: dial service: context deadline exceeded 
netbird> ERRO[0002] get client: dial service: context deadline exceeded 
netbird> ERRO[0004] get client: dial service: context deadline exceeded 
netbird> ERRO[0005] error while updating status: dial service: context deadline exceeded 
netbird> ERRO[0010] error while updating status: dial service: context deadline exceeded 
netbird> ERRO[0015] error while updating status: dial service: context deadline exceeded 
netbird> ERRO[0020] error while updating status: dial service: context deadline exceeded 
netbird> ERRO[0025] error while updating status: dial service: context deadline exceeded 
```

Looks like it tries to fetch the latest version...
