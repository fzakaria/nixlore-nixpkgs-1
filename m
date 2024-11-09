From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpgme: 1.23.2 -> 1.24.0
Date: Sat, 09 Nov 2024 06:17:51 +0000
Message-ID: <354635.rc1835287806@nixpkgs.nixlore.dev>
In-Reply-To: <354635.rc1835178205@nixpkgs.nixlore.dev>
References: <354635@nixpkgs.nixlore.dev> <354635.rc1835178205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354635#discussion_r1835287806
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpgme/default.nix b/pkgs/development/python-modules/gpgme/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "gpg" ];
> +
> +  meta = {
> +    description = "Python bindings to the GPGME API of the GnuPG cryptography library";
> +    homepage = "https://dev.gnupg.org/source/gpgme/browse/master/lang/python/";
> +    inherit (gpgme.meta) changelog license maintainers;

@Atemu @eclairevoyant Can you explain why I get
```
nix-repl> python3.pkgs.gpgme.meta.position
"nixpkgs/pkgs/development/python-modules/gpgme/default.nix:45"
```
here despite using `meta = gpgme.meta // ...`? C.f. https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1712991684
