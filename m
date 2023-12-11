From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode.cpptools: aarch64 support
Date: Mon, 11 Dec 2023 02:35:41 +0000
Message-ID: <273416.rc1421889805@nixpkgs.nixlore.dev>
In-Reply-To: <273416.patch.0d867b74bc64@nixpkgs.nixlore.dev>
References: <273416@nixpkgs.nixlore.dev> <273416.patch.0d867b74bc64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273416#discussion_r1421889805
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix
> @@ -30,14 +30,20 @@
>  
>  let
>    gdbDefaultsTo = if gdbUseFixed then "${gdb}/bin/gdb" else "gdb";
> +  base = if stdenv.hostPlatform.system == "x86_64-linux" then {

Why use `stdenv.hostPlatform.system` instead of `stdenv.system`?

Also, just a suggestion if you want to eliminate the if clauses, you can use a struct expression similar to this: https://github.com/NixOS/nixpkgs/pull/255185/files#diff-1e1071c682940fc6a95a879445b64519dae98cb30e354e9ea191f119259780ccR15
