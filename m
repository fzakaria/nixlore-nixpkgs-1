From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs.pkgs.consult-gh: modernize according to new melpaBuild
Date: Thu, 11 Jul 2024 04:19:37 +0000
Message-ID: <326235.rc1673379127@nixpkgs.nixlore.dev>
In-Reply-To: <326235.patch.6af5cd05bb2e@nixpkgs.nixlore.dev>
References: <326235@nixpkgs.nixlore.dev> <326235.patch.6af5cd05bb2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326235#discussion_r1673379127
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix
> @@ -1,46 +1,33 @@
> [...]
>      hash = "sha256-BZloG5RuQzC2RwCfvqPPhGcbsCabQWBnRHdU62rwNdo=";
>    };
>  
>    packageRequires = [
>      consult
>      embark
>      forge
> -    gh

It seems `gh` is needed at run time.

You can either use `propagatedUserEnvPkgs = [ gh ];` or patch the [source][1] to ensure `gh` is available.

[1]: https://github.com/armindarvish/consult-gh/blob/3a07139a1f7e38b959ce177a122c8f47c401d7fa/consult-gh.el#L39
