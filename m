From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: make cairo optional
Date: Tue, 21 Jan 2025 09:39:49 +0000
Message-ID: <375289.rc1923379610@nixpkgs.nixlore.dev>
In-Reply-To: <375289.patch.4fc79e674c33@nixpkgs.nixlore.dev>
References: <375289@nixpkgs.nixlore.dev> <375289.patch.4fc79e674c33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375289#discussion_r1923379610
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -88,6 +89,8 @@
>    withTreeSitter ? lib.versionAtLeast version "29",
>    withWebP ? lib.versionAtLeast version "29",
>    withX ? !(stdenv.hostPlatform.isDarwin || noGui || withPgtk),
> +  withCairo ? withX && !withXft,
> +  withXft ? false,

What is the motivation of adding `withXft`?

https://github.com/emacs-mirror/emacs/blob/64d314e0f6495de6fcf4f4c51e710b597a237e4f/configure.ac#L8077-L8083

> Emacs with libxft ... has a number of font rendering issues, and is being considered for removal in the next release of Emacs

After cairo becomes optional, users can use libxft without `withXft`.
