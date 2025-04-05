From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unofficial-homestuck-collection: init at 2.7.2
Date: Sat, 05 Apr 2025 05:44:12 +0000
Message-ID: <395534.rc2029710452@nixpkgs.nixlore.dev>
In-Reply-To: <395534.patch.516785e5eeee@nixpkgs.nixlore.dev>
References: <395534@nixpkgs.nixlore.dev> <395534.patch.516785e5eeee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395534#discussion_r2029710452
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unofficial-homestuck-collection/package.nix b/pkgs/by-name/un/unofficial-homestuck-collection/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +
> +  extraInstallCommands = ''
> +    install -d $out/share/{applications,icons}
> +    cp ${contents}/*.desktop -t $out/share/applications/
> +    cp -r ${contents}/usr/share/icons/* -t $out/share/icons/
> +    substituteInPlace $out/share/applications/*.desktop --replace-warn 'Exec=AppRun' "Exec=$out/bin/${pname}"

this should be replace-fail
