From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 010editor: init at 15.0.1
Date: Wed, 04 Dec 2024 21:21:08 +0000
Message-ID: <331313.rc1870295197@nixpkgs.nixlore.dev>
In-Reply-To: <331313.rc1870289904@nixpkgs.nixlore.dev>
References: <331313@nixpkgs.nixlore.dev> <331313.rc1870289904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331313#discussion_r1870295197
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_0/_010editor/package.nix b/pkgs/by-name/_0/_010editor/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +  dontConfigure = true;
> +
> +  nativeBuildInputs =
> +    lib.optionals stdenv.hostPlatform.isLinux [
> +      autoPatchelfHook
> +      makeWrapper
> +      qt5.wrapQtAppsHook
> +      stdenv.cc.cc

It is required by some Electron applications, for example. But you are right, I don't see why it belongs in the `nativeBuildInputs`. If at all, it should go in `buildInputs`. But since it is mentioned explicitly, I don't see why it should be included in either list.
