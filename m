From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-cpp: init
Date: Fri, 05 Jan 2024 06:35:05 +0000
Message-ID: <278536.rc1442537079@nixpkgs.nixlore.dev>
In-Reply-To: <278536.patch.d8bb8a6417b9@nixpkgs.nixlore.dev>
References: <278536@nixpkgs.nixlore.dev> <278536.patch.d8bb8a6417b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278536#discussion_r1442537079
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/llama-cpp.nix b/nixos/modules/services/misc/llama-cpp.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +
> +    systemd.services.llama-cpp = {
> +      description = "LLaMA C++ server";
> +      after = ["network-online.target"];

This is usually enough for servers.  See `man systemd.special`.

```suggestion
      after = ["network.target"];
```
