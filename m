From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: use DWARF exception handling for i686-w64-mingw32
Date: Sun, 06 Sep 2026 22:30:33 +0000
Message-ID: <367564.rc3945466929@nixpkgs.nixlore.dev>
In-Reply-To: <367564.patch.7bebe3e42a75@nixpkgs.nixlore.dev>
References: <367564@nixpkgs.nixlore.dev> <367564.patch.7bebe3e42a75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367564#discussion_r3945466929
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -40,15 +40,6 @@
>  
>  assert !enablePlugin -> disableGdbPlugin;
>  
> -# Note [Windows Exception Handling]

 Why remove the comment?  It seems like there's a bit of useful info in here.  If it's just because it's overly verbose maybe making a comment next to the flags explaining why this is 32bit only would be a good idea.  Perhaps something like:

```
# On i686, we do not have SEH, and have to use sjlj with dwarf2.
```
