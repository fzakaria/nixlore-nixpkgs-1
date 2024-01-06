From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-cpp: init
Date: Sat, 06 Jan 2024 18:43:47 +0000
Message-ID: <278536.rc1443823687@nixpkgs.nixlore.dev>
In-Reply-To: <278536.rc1443669869@nixpkgs.nixlore.dev>
References: <278536@nixpkgs.nixlore.dev> <278536.rc1443669869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278536#discussion_r1443823687
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/llama-cpp.nix b/nixos/modules/services/misc/llama-cpp.nix
> @@ -0,0 +1,115 @@
> [...]
> +        SystemCallFilter = [
> +          "@system-service"
> +          "~@debug"
> +          "~@mount"
> +          "~@privileged"
> +          "~@resources"
> +          "~@cpu-emulation"
> +          "~@obsolete"

`@system-service` did not include `~@privileged` and `~@resources` so I left those in, but removed the others.  Thanks for letting me know about this!
