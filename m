From: "HPRIOR" <HPRIOR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 24.11 - Unable to access tty when `xserver.videoDrivers = ["nvidia"]`specified
Date: Mon, 02 Dec 2024 16:53:55 +0000
Message-ID: <361112.c2512150110@nixpkgs.nixlore.dev>
In-Reply-To: <361112@nixpkgs.nixlore.dev>
References: <361112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361112#issuecomment-2512150110
X-GitHub-Login: HPRIOR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to 'solve' the issue. If I specify an appropriate display manager such as sddm or greetd (regreet), then I am able to login and pass the initial loading screen. I was initially using this which did not work:

```nix 
  services.greetd = let
    tuigreet = "${pkgs.greetd.tuigreet}/bin/tuigreet";
  in {
    enable = true;
    settings = rec {
      initial_session = {
        command = "${tuigreet} --greeting 'Welcome to NixOS!' --asterisks --remember --remember-user-session --time";
        user = "user";
      };
      default_session = initial_session;
    };
  };

```
