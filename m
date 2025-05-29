From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/etc-overlay: broken with Linux 6.15 on bcachefs systems
Date: Thu, 29 May 2025 13:28:45 +0000
Message-ID: <411910.c2919399814@nixpkgs.nixlore.dev>
In-Reply-To: <411910@nixpkgs.nixlore.dev>
References: <411910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411910#issuecomment-2919399814
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like this should do it:
```

    boot.kernelPatches = [
      {
        name = "bcachefs-fix-6_15";
        patch = null;
        extraConfig = ''
          UNICODE m
        '';
      }
    ];
```
