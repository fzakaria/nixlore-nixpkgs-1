From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regripper: init at unstable-2023-07-23
Date: Wed, 03 Jan 2024 13:19:21 +0000
Message-ID: <278373.rc1440444437@nixpkgs.nixlore.dev>
In-Reply-To: <278373.patch.a563b20aad7f@nixpkgs.nixlore.dev>
References: <278373@nixpkgs.nixlore.dev> <278373.patch.a563b20aad7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278373#discussion_r1440444437
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regripper/package.nix b/pkgs/by-name/re/regripper/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "keydet89";
> +    repo = "RegRipper3.0";
> +    rev = "cee174fb6f137b14c426e97d17945ddee0d31051";
> +    sha256 = "sha256-vejIRlcVjxQJpxJabJJcljODYr+lLJjYINVtAPObvkQ=";
> +  };
> +
> +  buildInputs = [ perl perlPackages.Parse-Win32Registry ];

We'll need the module at runtime as well, as otherwise we can't run the `regripper` script:

```sh
[nix-shell:~/.cache/nixpkgs-review/pr-278373-1]$ regripper 
Can't locate Parse/Win32Registry.pm in @INC (you may need to install the Parse::Win32Registry module) (@INC entries checked: /nix/store/6icf13zdmp9wkxc4n299vix9fsmx0jw7-perl-5.38.2/lib/perl5/site_perl/5.38.2/darwin-thread-multi-2level /nix/store/6icf13zdmp9wkxc4n299vix9fsmx0jw7-perl-5.38.2/lib/perl5/site_perl/5.38.2 /nix/store/6icf13zdmp9wkxc4n299vix9fsmx0jw7-perl-5.38.2/lib/perl5/5.38.2/darwin-thread-multi-2level /nix/store/6icf13zdmp9wkxc4n299vix9fsmx0jw7-perl-5.38.2/lib/perl5/5.38.2) at /nix/store/4lzl5lk7b13l5gk43yjkfwjz6nx06a5c-regripper-unstable-2023-07-23/share/regripper/rip.pl line 34.
BEGIN failed--compilation aborted at /nix/store/4lzl5lk7b13l5gk43yjkfwjz6nx06a5c-regripper-unstable-2023-07-23/share/regripper/rip.pl line 34.
```

```suggestion
  propagatedBuildInputs = [ perl perlPackages.Parse-Win32Registry ];
```

Might also consider to make a `perlEnv` wrapper instead like in https://github.com/NixOS/nixpkgs/blob/ef73683e6c3807bae7d97128b2b27373239fd8a4/pkgs/tools/security/regpg/default.nix#L10 so `regripper` can run a self-contained Perl environment.
