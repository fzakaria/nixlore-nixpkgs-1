From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs28-gtk2: remove
Date: Tue, 24 Sep 2024 06:53:56 +0000
Message-ID: <343355.rc1772735031@nixpkgs.nixlore.dev>
In-Reply-To: <343355.patch.91fc27ded917@nixpkgs.nixlore.dev>
References: <343355@nixpkgs.nixlore.dev> <343355.patch.91fc27ded917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343355#discussion_r1772735031
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -117,14 +114,11 @@
> [...]
>  assert (withGTK3 && !withNS && variant != "macport") -> withX || withPgtk;
>  
> -assert noGui -> !(withX || withGTK2 || withGTK3 || withNS || variant == "macport");
> +assert noGui -> !(withX || withGTK3 || withNS || variant == "macport");
>  assert withAcl -> stdenv.isLinux;
>  assert withAlsaLib -> stdenv.isLinux;
> -assert withGTK2 -> !(withGTK3 || withPgtk);
> -assert withGTK3 -> !withGTK2 || withPgtk;

Shouldn't it be `assert withGTK3 -> withPgtk;`?
