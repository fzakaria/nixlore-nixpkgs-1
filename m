From: "lukasaa050" <lukasaa050@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/etc-overlay: broken with Linux 6.15 on bcachefs systems
Date: Sun, 01 Jun 2025 19:29:13 +0000
Message-ID: <411910.c2927744656@nixpkgs.nixlore.dev>
In-Reply-To: <411910@nixpkgs.nixlore.dev>
References: <411910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411910#issuecomment-2927744656
X-GitHub-Login: lukasaa050
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bcachefs author commented here that the best way to bypass this, is to disable unicode until at least 6.16: [https://www.reddit.com/r/bcachefs/comments/1kqxc08/comment/mttj162/](https://www.reddit.com/r/bcachefs/comments/1kqxc08/comment/mttj162/)

so possibly this would work:
```
boot.kernelPatches = [
      {
        name = "bcachefs-fix-6_15";
        patch = null;
        extraConfig = ''
          UNICODE n
        '';
      }
    ];
```
