From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: fix build
Date: Sun, 17 Nov 2024 09:39:50 +0000
Message-ID: <356450.rc1845353655@nixpkgs.nixlore.dev>
In-Reply-To: <356450.patch.b932f695ed89@nixpkgs.nixlore.dev>
References: <356450@nixpkgs.nixlore.dev> <356450.patch.b932f695ed89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356450#discussion_r1845353655
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
> @@ -163,8 +163,11 @@ flutter319.buildFlutterApplication rec {
>    patches = [ ./make-build-reproducible.patch ];
>  
>    postPatch = ''
> +    if [ $cargoDepsCopy ]; then # That will be inherited to buildDartPackage and it doesn't have cargoDepsCopy

Can you explain why this fixes the issue? :D Because I don't understand it.

Also, the `substituteInPlace` should now be indented one level imo to keep consistency.
