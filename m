From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoami: init at 1.10.3
Date: Tue, 15 Oct 2024 08:47:38 +0000
Message-ID: <348647.rc1800722050@nixpkgs.nixlore.dev>
In-Reply-To: <348647.patch.964f3946dc93@nixpkgs.nixlore.dev>
References: <348647@nixpkgs.nixlore.dev> <348647.patch.964f3946dc93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348647#discussion_r1800722050
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whoami/package.nix b/pkgs/by-name/wh/whoami/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  ldflags = [ "-s" ];
> +
> +  CGO_ENABLED = 0;
> +
> +  doCheck = false;
> +
> +  meta = with lib; {

Remove `with lib;`.

We try to avoid as much as possible the use of `with` in front of an attribute set.
