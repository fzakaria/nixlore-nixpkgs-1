From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacspeak: 58.0 -> 59.0
Date: Thu, 10 Oct 2024 19:29:23 +0000
Message-ID: <291953.rc1795979777@nixpkgs.nixlore.dev>
In-Reply-To: <291953.patch.299f6e16e4df@nixpkgs.nixlore.dev>
References: <291953@nixpkgs.nixlore.dev> <291953.patch.299f6e16e4df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291953#discussion_r1795979777
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -5,6 +5,8 @@ let
>    inherit (self) callPackage;
>  in
>  {
> +  inherit (pkgs) emacspeak;

Applying this patch can fix issues mentioned [here].  However, whether this package should be moved to "by-name" needs discussion.

```patch
-   inherit (pkgs) emacspeak;
+   emacspeak = pkgs.emacspeak.override { emacs = self.emacs; };
```

[here]: https://github.com/NixOS/nixpkgs/pull/291953/files#r1795973277
