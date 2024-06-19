From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Wed, 19 Jun 2024 15:34:29 +0000
Message-ID: <307068.c2178993946@nixpkgs.nixlore.dev>
In-Reply-To: <307068@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#issuecomment-2178993946
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@codebam add the following so that you get an initrd shell and check the logs to know what went wrong: 

```
boot = {
  kernelParams = [
    # Boot into a shell in initrd
    "rd.systemd.unit=rescue.target"
  ];
  initrd.systemd.emergencyAccess = true;
};
```
