From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ophcrack-gui: init at 3.8.0
Date: Tue, 09 Apr 2024 10:50:07 +0000
Message-ID: <290496.rc1557430880@nixpkgs.nixlore.dev>
In-Reply-To: <290496.rc1557165087@nixpkgs.nixlore.dev>
References: <290496@nixpkgs.nixlore.dev> <290496.rc1557165087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290496#discussion_r1557430880
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/ophcrack/package.nix b/pkgs/by-name/op/ophcrack/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  buildPhase = ''
> +    make
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/ophcrack \
> +      --prefix PATH : "${libsForQt5.qtbase}/bin"

Yes i did try having qtbase in buildInputs without postInstall it results to,
"qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)"
