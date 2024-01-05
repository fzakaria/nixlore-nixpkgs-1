From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-cpp: init
Date: Fri, 05 Jan 2024 04:29:52 +0000
Message-ID: <278536.rc1442486162@nixpkgs.nixlore.dev>
In-Reply-To: <278536.patch.d8bb8a6417b9@nixpkgs.nixlore.dev>
References: <278536@nixpkgs.nixlore.dev> <278536.patch.d8bb8a6417b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278536#discussion_r1442486162
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/llama-cpp.nix b/nixos/modules/services/misc/llama-cpp.nix
> @@ -0,0 +1,115 @@
> [...]
> +        LockPersonality = true;
> +        RemoveIPC = true;
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        RestrictSUIDSGID = true;
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = [
> +          "~@debug"

An allowing-list starting with `@system-service` is recommended by `man systemd.exec`.

Adding `SystemCallErrorNumber = "EPERM"` would also be good.
