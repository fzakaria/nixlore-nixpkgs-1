From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiosonos: init at 0.1.9
Date: Sun, 23 Mar 2025 02:30:57 +0000
Message-ID: <392060.rc2008994864@nixpkgs.nixlore.dev>
In-Reply-To: <392060.rc2008989075@nixpkgs.nixlore.dev>
References: <392060@nixpkgs.nixlore.dev> <392060.rc2008989075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392060#discussion_r2008994864
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiosonos/default.nix b/pkgs/development/python-modules/aiosonos/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "aiosonos"
> +    "aiosonos.api"
> +  ];
> +
> +  meta = with lib; {

For reference:
```
nixpkgs on  master ❯ time nix eval .#win2xcur.meta.homepage
"https://github.com/quantum5/win2xcur"

real	0m4.625s
user	0m1.271s
sys	0m1.641s
nixpkgs on  master ❯ time nix eval .#difftastic.meta.homepage
"https://github.com/Wilfred/difftastic"

real	0m3.720s
user	0m1.314s
sys	0m1.504s
```
`difftastic` does not use `with lib;` while `win2xcur` does. This is not a large difference on my 5 year old macbook, but it is significantly larger on my raspberry pi.
