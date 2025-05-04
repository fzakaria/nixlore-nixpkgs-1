From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Sun, 04 May 2025 02:44:03 +0000
Message-ID: <384691.rc2072504107@nixpkgs.nixlore.dev>
In-Reply-To: <384691.patch.50a753f1e511@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev> <384691.patch.50a753f1e511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#discussion_r2072504107
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -112,6 +114,7 @@ let
>          "-D bundled-opus=OFF"
>          "-D bundled-speex=OFF"
>          "-D bundle-qt-translations=OFF"
> +        "-D bundled-gsl=OFF"

Why only for the client? The server does not use GSL? At least this CMake file suggests it as it looks like a global option. So I would add it to the server as well. https://github.com/mumble-voip/mumble/blob/b3cef6c11ae5039a31a0ea071d9253741b54cb8d/src/CMakeLists.txt#L17
