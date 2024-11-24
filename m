From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_lan-mouse:_0.9.1_=E2=86=92_0.10.0?=
Date: Sun, 24 Nov 2024 16:03:39 +0000
Message-ID: <358745.rc1855482762@nixpkgs.nixlore.dev>
In-Reply-To: <358745.patch.2fe2ad56a458@nixpkgs.nixlore.dev>
References: <358745@nixpkgs.nixlore.dev> <358745.patch.2fe2ad56a458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358745#discussion_r1855482762
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lan-mouse/package.nix b/pkgs/by-name/la/lan-mouse/package.nix
> @@ -1,32 +1,33 @@
> [...]
> +    hash = "sha256-ofiNgJbmf35pfRvZB3ZmMkCJuM7yYgNL+Dd5mZZqyNk=";
>    };
>  
>    nativeBuildInputs = [
> -    glib # needed in both {b,nativeB}uildInptus
>      pkg-config
>      wrapGAppsHook4
> +    git

They use `git` to obtain the latest tag for debugging. Can you patch it to re-use `version` instead? I have that coded here:

https://github.com/chaotic-cx/nyx/blob/376a2e022a5d8fa21cecb5bb0fef0cb54db5cdfc/pkgs/lan-mouse-git/default.nix#L18-22
