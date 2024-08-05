From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Mon, 05 Aug 2024 12:38:00 +0000
Message-ID: <325541.rc1704049724@nixpkgs.nixlore.dev>
In-Reply-To: <325541.patch.d96e77704c06@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.patch.d96e77704c06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1704049724
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
> @@ -0,0 +1,422 @@
> [...]
> +    workers = 8;
> +    enable-threads = true;
> +    close-on-exec = true;
> +    umask = "0022";
> +    ignore-sigpipe = true;
> +    ignore-write-errors = true;
> +    disable-write-exception = true;
> +  };

Is this basically **The** configuration to be used with weblate, or would people want to change this when they configure the module? Right now it's quite a pain to override.
