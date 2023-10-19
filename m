From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tomb: 2.9 -> 2.10
Date: Thu, 19 Oct 2023 17:29:13 +0000
Message-ID: <261750.rc1365892527@nixpkgs.nixlore.dev>
In-Reply-To: <261750.patch.db4c847f8697@nixpkgs.nixlore.dev>
References: <261750@nixpkgs.nixlore.dev> <261750.patch.db4c847f8697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261750#discussion_r1365892527
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tomb/default.nix b/pkgs/os-specific/linux/tomb/default.nix
> @@ -31,12 +31,13 @@ stdenv.mkDerivation rec {
>      install -Dm644 doc/tomb.1 $out/share/man/man1/tomb.1
>  
>      wrapProgram $out/bin/tomb \
> -      --prefix PATH : $out/bin:${lib.makeBinPath [ cryptsetup gettext gnupg pinentry util-linux e2fsprogs ]}
> +      --prefix PATH : $out/bin:${lib.makeBinPath [ cryptsetup gettext gnupg libargon2 pinentry sudo util-linux e2fsprogs ]}

How does this sudo work? I think sudo generally has to be a setuid binary provided by the system (`/run/wrappers/bin/sudo` on NixOS).
