From: "sascha8a" <sascha8a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxglove-cli: init at 1.0.23
Date: Thu, 19 Jun 2025 12:46:59 +0000
Message-ID: <417959.c2987989553@nixpkgs.nixlore.dev>
In-Reply-To: <417959@nixpkgs.nixlore.dev>
References: <417959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417959#issuecomment-2987989553
X-GitHub-Login: sascha8a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Implementing the `versionCheckHook` sadly results in the error `$HOME is not defined`.
> 
> Ah, one of those funny programs that just assumes things.
> 
> Anyway, can be worked around with something like:
> 
> ```nix
>   preVersionCheck = ''
>     export HOME=$(mktemp -d)
>   '';
>   versionCheckKeepEnvironment = [ "HOME" ];
> ```

Ah, thanks. Fixed in the recent push.
