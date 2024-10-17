From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesen: init at 2.0.0-unstable-2024-12-25
Date: Thu, 17 Oct 2024 17:53:39 +0000
Message-ID: <301666.rc1805181949@nixpkgs.nixlore.dev>
In-Reply-To: <301666.patch.87c9626b2287@nixpkgs.nixlore.dev>
References: <301666@nixpkgs.nixlore.dev> <301666.patch.87c9626b2287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301666#discussion_r1805181949
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mesen/package.nix b/pkgs/by-name/me/mesen/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  runtimeDeps = [ gtk3 ];
> +
> +  postInstall = ''
> +    ln -s ${passthru.core}/lib/MesenCore.* $out/lib/mesen
> +  '';
> +
> +  # according to upstream, compiling with clang creates a faster binary
> +  passthru.core = clangStdenv.mkDerivation {

any chance you can set `enableParallelBuilding = true` on this?  It's quite slow, and it seemed to work when I set it locally.
