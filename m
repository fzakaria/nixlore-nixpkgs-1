From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-cpp: init
Date: Sat, 06 Jan 2024 09:28:10 +0000
Message-ID: <278536.rc1443669869@nixpkgs.nixlore.dev>
In-Reply-To: <278536.patch.d8bb8a6417b9@nixpkgs.nixlore.dev>
References: <278536@nixpkgs.nixlore.dev> <278536.patch.d8bb8a6417b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278536#discussion_r1443669869
X-GitHub-Login: jian-lin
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

Sorry, I should have mentioned that many `~@foo` are redundant after adding `@system-service` to the front.  You can check that by running `systemd-analyze security llama-cpp`.

Leaving some redundant ones here may act as a not-so-good example for future contributors writing hardening options.
