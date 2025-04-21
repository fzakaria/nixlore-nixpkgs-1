From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apparmor: 4.0.3 -> 4.1.0, rewrite
Date: Mon, 21 Apr 2025 10:33:22 +0000
Message-ID: <400430.rc2052240801@nixpkgs.nixlore.dev>
In-Reply-To: <400430.patch.1d315c8bb16c@nixpkgs.nixlore.dev>
References: <400430@nixpkgs.nixlore.dev> <400430.patch.1d315c8bb16c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400430#discussion_r2052240801
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libapparmor/package.nix b/pkgs/by-name/li/libapparmor/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +      };
> +
> +      prePatch = ''
> +        patchShebangs .
> +        substituteInPlace ./common/Make.rules \
> +          --replace-fail "/usr/bin/pod2man" "${lib.getExe' buildPackages.perl "pod2man"}" \
> +          --replace-fail "/usr/bin/pod2html" "${lib.getExe' buildPackages.perl "pod2html"}" \
> +          --replace-fail "/usr/share/man" "share/man"

These patches are not strictly speaking necessary, they are patching make variables which we can set via `makeFlags`:
```nix
  makeFlags = [
    # ...
    "POD2MAN=${lib.getExe' buildPackages.perl "pod2man"}"
    "POD2HTML=${lib.getExe' buildPackages.perl "pod2html"}"
    "MANDIR=share/man"
  ];
```
