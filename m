From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/open-webui: 500: Internal Error caused by RuntimeError: Could not determine home directory
Date: Wed, 28 May 2025 23:51:10 +0000
Message-ID: <411914.c2917861802@nixpkgs.nixlore.dev>
In-Reply-To: <411914@nixpkgs.nixlore.dev>
References: <411914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411914#issuecomment-2917861802
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manually setting `HOME` seems to work around the issue.
```nix
  services.open-webui = {
    enable = true;
    environment = {
      HOME = "/var/lib/open-webui";
    };
  };
```
