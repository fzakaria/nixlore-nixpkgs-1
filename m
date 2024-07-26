From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.ms-vscode-cpptools: 1.20.5 -> 1.21.4
Date: Fri, 26 Jul 2024 15:29:44 +0000
Message-ID: <330165.rc1693260030@nixpkgs.nixlore.dev>
In-Reply-To: <330165.patch.1ba8539cc0b0@nixpkgs.nixlore.dev>
References: <330165@nixpkgs.nixlore.dev> <330165.patch.1ba8539cc0b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330165#discussion_r1693260030
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix
> @@ -40,13 +40,14 @@
>  
>  let
>    gdbDefaultsTo = if gdbUseFixed then "${gdb}/bin/gdb" else "gdb";
> +  isx86Linux = stdenv.system == "x86_64-linux";

I think this should be `stdenv.hostPlatform.system`
