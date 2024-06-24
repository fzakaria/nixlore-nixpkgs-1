From: "Jdogzz" <Jdogzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use Blu-ray menus in VLC due to error complaining Java is missing
Date: Mon, 24 Jun 2024 02:39:05 +0000
Message-ID: <321924.c2185479701@nixpkgs.nixlore.dev>
In-Reply-To: <321924@nixpkgs.nixlore.dev>
References: <321924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321924#issuecomment-2185479701
X-GitHub-Login: Jdogzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Along with that package overlay I found that I needed the following in my configuration.nix:

```
  programs.java = {
    enable = true;
    package = pkgs.jdk17;
  };
```
After rebuilding and rebooting, VLC was able to pick up everything it needed.
