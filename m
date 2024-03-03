From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_xournalpp:_1.2.2_=E2=86=92_1.2.3?=
Date: Sun, 03 Mar 2024 15:18:35 +0000
Message-ID: <292764.rc1510296960@nixpkgs.nixlore.dev>
In-Reply-To: <292764.rc1509951806@nixpkgs.nixlore.dev>
References: <292764@nixpkgs.nixlore.dev> <292764.rc1509951806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292764#discussion_r1510296960
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36395,7 +36395,7 @@ with pkgs;
>      inherit (gnome2) libgnomecanvas;
>    };
>  
> -  xournalpp = callPackage ../applications/graphics/xournalpp {
> +  xournalpp = darwin.apple_sdk_11_0.callPackage ../applications/graphics/xournalpp {

No, it's not caused by binutils. Darwin build is broken on master as well:
```
xournalpp> CMake Error at cmake/find/FindCXX17.cmake:39 (message):
xournalpp>   optional header not found
xournalpp> Call Stack (most recent call first):
xournalpp>   CMakeLists.txt:80 (find_package)
```
