From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opencv: fix `!= "x86_64-darwin"` check; also use `lib.systems.equals`
Date: Fri, 02 May 2025 23:19:38 +0000
Message-ID: <403629.rc2072231957@nixpkgs.nixlore.dev>
In-Reply-To: <403629.rc2072229045@nixpkgs.nixlore.dev>
References: <403629@nixpkgs.nixlore.dev> <403629.rc2072229045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403629#discussion_r2072231957
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -103,6 +103,7 @@ let
>      optionalString
>      ;
>    inherit (lib.trivial) flip;
> +  sysEquals = lib.systems.equals;

That's a subjective style nit. I'd appreciate it if it wasn't phrased as an instruction to change or an implication of bad code. :wink: 

The existing code in this file is inheriting almost all functions it uses from `lib`. `inherit (lib.systems) equals` would be in keeping with the code, however `equals` is an ambiguous name, so I went with `sysEquals`.

It's less about how many times its used and more about keeping the line length short & readable later on in those two usages.

That said, I have no strong feelings here, I'm happy to change if people prefer a different style.
