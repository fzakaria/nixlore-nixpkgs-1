From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: init at 2.60.1
Date: Fri, 04 Oct 2024 13:48:51 +0000
Message-ID: <314934.rc1787749225@nixpkgs.nixlore.dev>
In-Reply-To: <314934.rc1787587963@nixpkgs.nixlore.dev>
References: <314934@nixpkgs.nixlore.dev> <314934.rc1787587963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314934#discussion_r1787749225
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyfa/package.nix b/pkgs/by-name/py/pyfa/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +in
> +appimageTools.wrapType1 {
> +  inherit pname version src;
> +
> +  extraInstallCommands = ''
> +    install -m 444 -D ${appimageContents}/pyfa.desktop -t $out/share/applications
> +    substituteInPlace $out/share/applications/pyfa.desktop \
> +      --replace-warn 'Exec=pyfa' 'Exec=${pname}'

What is a noop? 

I guess I can remove this, I used make desktop item in the flake but wasn't sure how to use this as package
