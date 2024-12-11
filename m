From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kasmvnc: init at 1.3.3
Date: Wed, 11 Dec 2024 00:50:11 +0000
Message-ID: <363943.rc1879151207@nixpkgs.nixlore.dev>
In-Reply-To: <363943.patch.3dbca606e7eb@nixpkgs.nixlore.dev>
References: <363943@nixpkgs.nixlore.dev> <363943.patch.3dbca606e7eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363943#discussion_r1879151207
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kasmvnc/package.nix b/pkgs/by-name/ka/kasmvnc/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +  fixupPhase = ''
> +    substituteInPlace \
> +      $out/bin/kasmvncserver \
> +      --replace-fail "/usr/bin/perl" "${perl}/bin/perl"
> +    wrapProgram $out/bin/kasmvncserver \
> +      --prefix PERL5LIB : ${mkPerlLibraryPath perlLibs}:$out/share/perl5
> +
> +    patchelf --set-rpath "${lib.makeLibraryPath rpathLibs}" $out/bin/Xkasmvnc

Why not autoPatchelfHook?
