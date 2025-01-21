From: "kilesduli" <kilesduli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: make cairo optional
Date: Tue, 21 Jan 2025 06:23:03 +0000
Message-ID: <375289.rc1923132616@nixpkgs.nixlore.dev>
In-Reply-To: <375289.rc1922887896@nixpkgs.nixlore.dev>
References: <375289@nixpkgs.nixlore.dev> <375289.rc1922887896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375289#discussion_r1923132616
X-GitHub-Login: kilesduli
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

But if that's the case, when someone manually enables Xft without specifying withCairo = false;, the checks in configure.ac will always prioritize using Cairo.
