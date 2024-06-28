From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] convmv: add Darwin support, reformat & migrate to pkgs/by-name
Date: Fri, 28 Jun 2024 07:32:44 +0000
Message-ID: <321858.rc1658285561@nixpkgs.nixlore.dev>
In-Reply-To: <321858.patch.d44cc3b61686@nixpkgs.nixlore.dev>
References: <321858@nixpkgs.nixlore.dev> <321858.patch.d44cc3b61686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321858#discussion_r1658285561
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/convmv/package.nix b/pkgs/by-name/co/convmv/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  prePatch =
> +    lib.optionalString finalAttrs.doCheck ''
> +      tar -xf testsuite.tar
> +    ''
> +    + ''
> +      patchShebangs --host .
> +    '';

I find the order a bit unintuitive. Do files unpacked from `testsuite.tar` also need the shebangs patched? If not I'd find the following more intuitive:

```suggestion
  prePatch = ''
      patchShebangs --host .
    '' + lib.optionalString finalAttrs.doCheck ''
      tar -xf testsuite.tar
    '';
```
