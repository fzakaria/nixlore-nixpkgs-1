From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autologin: init at 1.0.0
Date: Sat, 20 Sep 2025 19:06:31 +0000
Message-ID: <340557.c3315179102@nixpkgs.nixlore.dev>
In-Reply-To: <340557@nixpkgs.nixlore.dev>
References: <340557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340557#issuecomment-3315179102
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reply. Here is how I solved the problem for me in the meantime:

```nix
  services.greetd = {
    enable = true;
    settings = {
      # This is sufficient for auto-login as of 2025-05.
      default_session = {
        command = pkgs.lib.getExe pkgs.sway;
        user = "me";
      };
    };
    vt = 7; # use tty7
  };
```
