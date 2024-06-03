From: "jhakonen" <jhakonen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Freshrss does not do initial configuration automatically
Date: Mon, 03 Jun 2024 19:41:40 +0000
Message-ID: <316624.c2145980757@nixpkgs.nixlore.dev>
In-Reply-To: <316624@nixpkgs.nixlore.dev>
References: <316624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316624#issuecomment-2145980757
X-GitHub-Login: jhakonen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, seems that it does indeed fix it. :+1: 

Tested this by starting from scratch:
1. Removed freshrss's nix configuration
2. Ran nixos rebuild
3. Tried accessing freshrss's web page and got 404 error
4. Moved `/var/lib/freshrss` to another location
5. Added freshrss's nix configuration back in and applied your fix
6. Ran nixos rebuild again
7. Tried accessing freshrss's web page and got the expected main stream page

Also another side benefit is that it is now possible to change admin's password via `services.freshrss.passwordFile`. Previously it required also running of `freshrss-config.service` manually afterwards.
