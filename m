From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains.*: update versions
Date: Sun, 17 Mar 2024 12:28:33 +0000
Message-ID: <293308.rc1527494318@nixpkgs.nixlore.dev>
In-Reply-To: <293308.patch.000774b8e92b@nixpkgs.nixlore.dev>
References: <293308@nixpkgs.nixlore.dev> <293308.patch.000774b8e92b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293308#discussion_r1527494318
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -240,8 +240,6 @@ rec {
>            --replace-needed libssl.so.10 libssl.so \
>            --replace-needed libcrypto.so.10 libcrypto.so
>  
> -        interp="$(cat $NIX_CC/nix-support/dynamic-linker)"
> -        patchelf --set-interpreter $interp $PWD/plugins/intellij-rust/bin/linux/*/intellij-rust-native-helper
>          chmod +x $PWD/plugins/intellij-rust/bin/linux/*/intellij-rust-native-helper

Not that there’s any harm in having this, but it looks like in the latest release both the x86-64 and arm64 binaries have the executable bit set.
