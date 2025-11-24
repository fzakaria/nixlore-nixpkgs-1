From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/clamav: add ClamAV on-access scanner support
Date: Mon, 24 Nov 2025 10:07:48 +0000
Message-ID: <375635.c3569901075@nixpkgs.nixlore.dev>
In-Reply-To: <375635@nixpkgs.nixlore.dev>
References: <375635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375635#issuecomment-3569901075
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This leads to 

```
    services.clamav.daemon = {
      enable = true;
      settings = {
        LogTime = true;
        LogClean = true;
        LogVerbose = true;
        ExtendedDetectionInfo = true;
        ExitOnOOM = true;
        TCPSocket = 3310;
        TCPAddr = [ "127.0.0.1" ];
      };
    };
```

to not work anymore, i.e. the port 3310 is not open anymore.
