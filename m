From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyfa: init at 2.60.1
Date: Fri, 04 Oct 2024 13:02:28 +0000
Message-ID: <314934.rc1787685212@nixpkgs.nixlore.dev>
In-Reply-To: <314934.rc1787587963@nixpkgs.nixlore.dev>
References: <314934@nixpkgs.nixlore.dev> <314934.rc1787587963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314934#discussion_r1787685212
X-GitHub-Login: SuperSandro2000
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

Isn't it by default a noop? I think we should dropt this.
