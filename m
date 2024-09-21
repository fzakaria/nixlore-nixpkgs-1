From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add CPU model support to target platform
Date: Sat, 21 Sep 2024 13:09:56 +0000
Message-ID: <313539.rc1769554127@nixpkgs.nixlore.dev>
In-Reply-To: <313539.patch.d0d1e74f7c92@nixpkgs.nixlore.dev>
References: <313539@nixpkgs.nixlore.dev> <313539.patch.d0d1e74f7c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313539#discussion_r1769554127
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -25,7 +25,24 @@ let
>    inspect = import ./inspect.nix { inherit lib; };
>    platforms = import ./platforms.nix { inherit lib; };
>    examples = import ./examples.nix { inherit lib; };
> -  architectures = import ./architectures.nix { inherit lib; };
> +
> +  architectures = throw "lib.systems.architectures was deprecated and replaced via the new cpuModel attribute";

Deprecated has a specific meaning of "still works but we will remove in the future".  
By using a throw, it no longer works.

```suggestion
  architectures = throw "architectures was replaced by `cpuModel` attribute";
```
