From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: fix default values of withFoo flags after overrideAttrs
Date: Tue, 17 Dec 2024 05:37:48 +0000
Message-ID: <365784.rc1887924520@nixpkgs.nixlore.dev>
In-Reply-To: <365784.patch.19e5b177f1f4@nixpkgs.nixlore.dev>
References: <365784@nixpkgs.nixlore.dev> <365784.patch.19e5b177f1f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365784#discussion_r1887924520
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -496,20 +478,91 @@ mkDerivation (finalAttrs: {
> [...]
> +    assert finalAttrs.withAcl -> stdenv.hostPlatform.isLinux;
> +    assert finalAttrs.withAlsaLib -> stdenv.hostPlatform.isLinux;
> +    assert finalAttrs.withGpm -> stdenv.hostPlatform.isLinux;
> +    assert
> +      finalAttrs.withNS -> stdenv.hostPlatform.isDarwin && !(finalAttrs.withX || variant == "macport");
> +    assert finalAttrs.withPgtk -> finalAttrs.withGTK3 && !finalAttrs.withX;
> +    assert finalAttrs.withXwidgets -> !finalAttrs.noGui && (finalAttrs.withGTK3 || finalAttrs.withPgtk);
> +    true; # dummy value to make syntax right

This works but maybe we can improve it.
