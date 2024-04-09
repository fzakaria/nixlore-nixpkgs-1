From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 4.9.3 -> 5.0.1
Date: Tue, 09 Apr 2024 17:44:59 +0000
Message-ID: <301553.rc1558076068@nixpkgs.nixlore.dev>
In-Reply-To: <301553.rc1558056612@nixpkgs.nixlore.dev>
References: <301553@nixpkgs.nixlore.dev> <301553.rc1558056612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301553#discussion_r1558076068
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman/default.nix b/pkgs/applications/virtualization/podman/default.nix
> @@ -57,21 +58,27 @@ let
> [...]
> -    hash = "sha256-PdAXcXtc/Jl3ttWWB6TciiOwWescJ51Glhf2ZhOw550=";
> +    hash = "sha256-XgLrPLswLmaB9FYXKEMLP+7KT/OY50z3JKz8DvMLrEE=";
>    };
>  
>    patches = [
> +    (substituteAll {
> +      src = ./hardcode-paths.patch;
> +      inherit crun runc gvisor youki conmon;

Why would we want to limit this - to reduce the number of dependencies?

But, if `runc` is obsolete, why would upstream still continue supporting it?

Since upstream continues supporting it, wouldn't that imply that it is valuable to have it as an option?

Also, if we don't want to support `runc`, shouldn't we delete it from nixpkgs?
