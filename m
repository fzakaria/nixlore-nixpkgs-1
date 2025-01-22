From: "njdom24" <njdom24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamescope cannot be used to launch Steam games
Date: Wed, 22 Jan 2025 12:59:54 +0000
Message-ID: <351516.c2607186592@nixpkgs.nixlore.dev>
In-Reply-To: <351516@nixpkgs.nixlore.dev>
References: <351516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351516#issuecomment-2607186592
X-GitHub-Login: njdom24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anecdotally, I've been using ananicy on gamescope for the past few weeks, and haven't hit this issue myself.

> It looks like using ananicy instead of CAP_SYS_NICE to manage gamescope's niceness might work as a workaround. I have added the following to my config and will see if it stops the slowdown that occurs:
> 
> ```
>   programs.gamescope = {
>     enable = true;
>     capSysNice = false;
>   };
> 
>   services.ananicy = {
>     enable = true;
>     package = pkgs.ananicy-cpp;
>     rulesProvider = pkgs.ananicy-cpp;
>     extraRules = [
>       {
>         "name" = "gamescope";
>         "nice" = -20;
>       }
>     ];
>   };
> ```
