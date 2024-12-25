From: "darwincereska" <darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] manager-io: init at 24.12.23.1999
Date: Wed, 25 Dec 2024 19:00:16 +0000
Message-ID: <368162.c2561977406@nixpkgs.nixlore.dev>
In-Reply-To: <368162@nixpkgs.nixlore.dev>
References: <368162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368162#issuecomment-2561977406
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> use this as an example. quick warning when you install it check if you are able to create businesses or able to click on them without crashing.
> 
> ```nix
> {
> 	stdenv,
> 	fetchurl,
> 	lib,
> 	appimageTools,
> 
> 	icu,
> 	webkitgtk_6_0,
> 	webkitgtk_4_0, # for older devices
> 	mono,
> 	libnotify,
> 	lttng-ust,
> }: 
> 
> let 
> 	pname = "manager-io";
> 	version = "24.12.23.1999";
>   name = "${pname}-${version}";
> 	src = fetchurl {
> 	  url = "https://github.com/Manager-io/Manager/releases/download/${version}/Manager-linux-x64.AppImage";
> 		hash = "sha256-RwpuI08w0lnP+2V4tiubw4wzc6ya6sAajJi4k5eUyzo=";
> 	}; 
> 
> 	appimageContents = appimageTools.extract {
> 		inherit pname version src;
> 
> 		postExtra = 
> 			let 
> 				libPath = lib.makeLibraryPath [
> 					icu
> 					webkitgtk_6_0
> 					webkitgtk_4_0 # for older devices
> 					mono 
> 					libnotify
> 					stdenv.cc.cc
> 					lttng-ust
> 				];
> 
> 			in ''
> 				patchelf \
> 					--add-needed libicui18n.so \
> 					--add-needed libicuuc.so \
> 					$out/opt/manager/libcoreclr.so \
> 					$out/opt/manager/*System.Globalization.Native.so
> 				patchelf \
> 					--add-needed libgssapi_krb5.so \
> 					$out/opt/manager/*System.Net.Security.Native.so
> 				patchelf --replace-needed liblttng-ust.so.0 liblttng-ust.so $out/opt/manager/libcoreclrtraceptprovider.so
> 				patchelf --add-needed libssl.so \
> 					 $out/opt/manager/*System.Security.Cryptography.Native.OpenSsl.so
> 				patchelf \
> 					--set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> 					--set-rpath "${libPath}" \
> 					$out/opt/manager/ManagerDesktop
> 			'';
>     };
> in
> 
> appimageTools.wrapType2 {
> 	inherit pname version src;
> 
>   extraInstallCommands = ''
>     install -m 444 -D ${appimageContents}/manager.desktop -t $out/share/applications
> 		cp -r ${appimageContents}/usr/share/icons $out/share
>   '';
> 
> 	extraPkgs = pkgs: with pkgs; [
> 		icu 
> 		webkitgtk_6_0
> 		webkitgtk_4_0 # for older devices
> 		mono 
> 		libnotify
> 		stdenv.cc.cc
> 		lttng-ust
> 	];
> 
>   meta = {
>     description = "Free Accounting software for Windows, Mac and Linux";
>     homepage = "https://www.manager.io";
>     license = with lib.licenses; [ unfree ];
>     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
>     platforms = [
>       "x86_64-linux"
>     ];
>   };
> }
> ```
alright
