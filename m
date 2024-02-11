From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skimpdf: init at 1.7.2
Date: Sun, 11 Feb 2024 17:19:54 +0000
Message-ID: <277052.rc1485632123@nixpkgs.nixlore.dev>
In-Reply-To: <277052.patch.4b094f515375@nixpkgs.nixlore.dev>
References: <277052@nixpkgs.nixlore.dev> <277052.patch.4b094f515375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277052#discussion_r1485632123
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skimpdf/package.nix b/pkgs/by-name/sk/skimpdf/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    cp -R *.app $out/Applications
> +  '';
> +
> +  meta = with lib; {
> +    description = "Skim is a PDF reader and note-taker for OS X";
> +    homepage = "https://skim-app.sourceforge.io/";
> +    license = licenses.bsd0;
> +    mainProgram = "Skim.app";

If there is one `mainProgram` you shouldn't copy multiple binaries to $out (`cp -R *.app $out/Applications` in installPhase)

If there are many executables, this `meta.mainProgram` should not be defined

https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
