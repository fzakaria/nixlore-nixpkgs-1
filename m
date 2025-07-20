From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atalkd: init
Date: Sun, 20 Jul 2025 22:22:13 +0000
Message-ID: <425554.c3094828438@nixpkgs.nixlore.dev>
In-Reply-To: <425554@nixpkgs.nixlore.dev>
References: <425554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425554#issuecomment-3094828438
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this new module needs to be added to `nixos/modules/module-list.nix`
> 
> Additionally, what happens if theres no interface specific config and the config file is empty? The daemon seems to run ok from my testing but should this raise a warning? Example:
> 
> ```
> {
>   services.atalkd = {
>     enable = true;
>   };
> }
> ```

In the case that there is no config you can just set `services.atalkd = { enable = true; }` which will set `interfaces` to `{}` and ultimately lead to an empty config file, which is valid and works fine in my testing. It shouldn't raise a warning, it's correct to have an empty file, it basically means "all interfaces".
