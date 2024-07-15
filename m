From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: trivialBuild should retire in favor of melpaBuild
Date: Mon, 15 Jul 2024 23:29:10 +0000
Message-ID: <278925.c2229614766@nixpkgs.nixlore.dev>
In-Reply-To: <278925@nixpkgs.nixlore.dev>
References: <278925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278925#issuecomment-2229614766
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The minimal `melpaBuild` equivalent is
> 
> ```nix
>   e.melpaBuild {
>     pname = "foo";
>     version = "0-unstable-2024-07-15";
>     # version = "20240715.0"; # if your Nixpkgs is old
>     src = builtins.toFile "foo.el" ''
>       ;;; foo.el ---
>       (defun foo-three () 3) (provide 'foo)
>     '';
>   };
> ```
> 
> The first line (file header) `;;; foo.el ---` is needed by `melpaBuild` to generate `foo-pkg.el`.

Thanks! Good catch: that line was necessary for melpaBuild but not for trivialBuild

> If `trivialBuild` works well for your use case, then there is no need to switch to `melpaBuild`. `melpaBuild` is still a good fit for "normal" packages.

That'd be good enough for my use case, I was going off the impression from this issue title that trivialBuild is on the way to becoming obsolete but if it's still available that's nice.
