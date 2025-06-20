From: "podium868909" <podium868909@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llama-swap: init at v137 & llama-swap: init module
Date: Fri, 20 Jun 2025 13:49:46 +0000
Message-ID: <417516.c2991720702@nixpkgs.nixlore.dev>
In-Reply-To: <417516@nixpkgs.nixlore.dev>
References: <417516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417516#issuecomment-2991720702
X-GitHub-Login: podium868909
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the addition of the UI to the package, I was not aware of it when i created this PR 😅.
Regarding the module sorry, i am not very sure what you meant by "run as a user service here", should i just modify the service to use ```systemd.user.services.llama-swap``` to replace ```systemd.services.llama-swap```
or do something like something like:
```nix 
services.llama-swap = {
  package = pkgs.llama-swap;
  instances = {
    john = {
      enable = true;
      ...
    },
    doe = {
      enable = true;
      ...
    }
  }
```
