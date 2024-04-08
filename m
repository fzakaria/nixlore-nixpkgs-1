From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luau-lsp: init at 1.28.1
Date: Mon, 08 Apr 2024 08:24:18 +0000
Message-ID: <297426.rc1555417274@nixpkgs.nixlore.dev>
In-Reply-To: <297426.rc1554560120@nixpkgs.nixlore.dev>
References: <297426@nixpkgs.nixlore.dev> <297426.rc1554560120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297426#discussion_r1555417274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luau-lsp/package.nix b/pkgs/by-name/lu/luau-lsp/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  # Build fails if this is false
> +  dontUseCmakeConfigure = true;
> +
> +  nativeBuildInputs = [ cmake ]
> +    ++ lib.optional stdenv.isLinux gcc9;

What's the error? Has upstream maybe a fix for that already or it is a one line fix? Does upstream set Werror? I think it does. We want to patch that out to prevent unforeseen breakages in the future and reduce the chore on us https://github.com/JohnnyMorganz/luau-lsp/blob/131653d303ea89f183659d81e45babeb59f9f794/CMakeLists.txt#L76
