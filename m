From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xrdp only binding to ipv6 and not using port settings from ini
Date: Tue, 05 May 2026 23:03:41 +0000
Message-ID: <304855.c4383780818@nixpkgs.nixlore.dev>
In-Reply-To: <304855@nixpkgs.nixlore.dev>
References: <304855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304855#issuecomment-4383780818
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent several hours today trying to make XRDP work with Hyper-V and VMConnect in my NixOS VM.  It was a bit annoying to discover the whole reason why it basically didn't work right away is because the default behavior of xrdp is to ignore any port settings provided in the configuration file if also specified on the CLI.  I only finally figured it out looking through the journalctl output for xrdp.service when I saw:

```
--port parameter found, ini override [3389]
```

Anyway, since working configuration examples seem a bit thin on the ground, I'll go ahead and provide my known working configuration here, at least for the current NixOS unstable and an up to date Windows 11 installation:

```
  services = {
    xrdp = {
      defaultWindowManager = "${pkgs.i3}/bin/i3";
      enable = true;
      extraConfDirCommands = ''
        substituteInPlace $out/xrdp.ini \
          --replace-fail 'port=3389' 'port=vsock://-1:3389' \
          --replace-fail '#vmconnect=true' 'vmconnect=true' \
          --replace-fail 'security_layer=negotiate' 'security_layer=rdp' \
          --replace-fail 'crypt_level=high' 'crypt_level=none' \
          --replace-fail 'bitmap_compression=true' 'bitmap_compression=false'
      '';
    };
  };

  systemd.services.xrdp.serviceConfig.ExecStart = lib.mkForce "${pkgs.xrdp}/bin/xrdp --nodaemon --config /etc/xrdp/xrdp.ini";

  virtualisation.hypervGuest.enable = true;
```

Overriding the build to enable vsock doesn't appear to be required at least at this point.  But the systemd service ExecStart specifying a port in the current version of the module is definitely still causing some headaches.
