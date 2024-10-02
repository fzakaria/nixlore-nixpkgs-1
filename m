From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nchat:_3.67_=E2=86=92_5.2.11,_move_to_by-name,_?= =?utf-8?q?add_luftmensch-luftmensch_to_maintainers?=
Date: Wed, 02 Oct 2024 09:56:35 +0000
Message-ID: <345606.rc1784205217@nixpkgs.nixlore.dev>
In-Reply-To: <345606.rc1784106426@nixpkgs.nixlore.dev>
References: <345606@nixpkgs.nixlore.dev> <345606.rc1784106426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345606#discussion_r1784205217
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nc/nchat/package.nix b/pkgs/by-name/nc/nchat/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace lib/tgchat/ext/td/CMakeLists.txt \
> +      --replace "get_git_head_revision" "#get_git_head_revision"
> +    substituteInPlace lib/tgchat/CMakeLists.txt \
> +      --replace-fail "list(APPEND OPENSSL_ROOT_DIR" "#list(APPEND OPENSSL_ROOT_DIR"
> +    substituteInPlace src/main.cpp \
> +      --replace-fail 'FileUtil::DirName(FileUtil::GetSelfPath()) + "/../" ' ""

Looking at the code, it should work just fine. In fact, that way it's cleaner that trying to modify the source code.
I'll give it a try to confirm and if it works as expected, I'll push the modifications.
