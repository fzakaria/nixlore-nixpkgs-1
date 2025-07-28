From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linux-pam: 1.6.1 -> 1.7.1
Date: Mon, 28 Jul 2025 10:12:10 +0000
Message-ID: <418255.rc2235711223@nixpkgs.nixlore.dev>
In-Reply-To: <418255.rc2235654487@nixpkgs.nixlore.dev>
References: <418255@nixpkgs.nixlore.dev> <418255.rc2235654487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418255#discussion_r2235711223
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-pam/package.nix b/pkgs/by-name/li/linux-pam/package.nix
> @@ -3,96 +3,117 @@
> [...]
>      db4
> +    libeconf
>      libxcrypt
>    ]
> -  ++ lib.optional stdenv.buildPlatform.isLinux audit;
> +  ++ lib.optionals stdenv.buildPlatform.isLinux [
> +    audit
> +    systemdMinimal

Good call (wrong review comment):

```
linux-pam> Linux-PAM 1.7.1
linux-pam>
linux-pam>   User defined options
linux-pam>     audit        : enabled
linux-pam>     auto_features: auto
linux-pam>     bindir       : /nix/store/fpjjk1xj0vyb3m3m2cslbvh8xxlh088s-linux-pam-1.7.1/bin
linux-pam>     buildtype    : plain
linux-pam>     elogind      : disabled
linux-pam>     examples     : false
linux-pam>     includedir   : /nix/store/fpjjk1xj0vyb3m3m2cslbvh8xxlh088s-linux-pam-1.7.1/include
linux-pam>     infodir      : /nix/store/fpjjk1xj0vyb3m3m2cslbvh8xxlh088s-linux-pam-1.7.1/share/info
linux-pam>     libdir       : /nix/store/fpjjk1xj0vyb3m3m2cslbvh8xxlh088s-linux-pam-1.7.1/lib
linux-pam>     libexecdir   : /nix/store/fpjjk1xj0vyb3m3m2cslbvh8xxlh088s-linux-pam-1.7.1/libexec
linux-pam>     localedir    : /nix/store/fpjjk1xj0vyb3m3m2cslbvh8xxlh088s-linux-pam-1.7.1/share/locale
linux-pam>     logind       : enabled
linux-pam>     mandir       : /nix/store/pn96n0wgsd7wzs8nyipvpw0mmjm2s4ls-linux-pam-1.7.1-man/share/man
linux-pam>     nis          : disabled
linux-pam>     pam_lastlog  : enabled
linux-pam>     pam_unix     : enabled
linux-pam>     prefix       : /nix/store/fpjjk1xj0vyb3m3m2cslbvh8xxlh088s-linux-pam-1.7.1
linux-pam>     sbindir      : /nix/store/fpjjk1xj0vyb3m3m2cslbvh8xxlh088s-linux-pam-1.7.1/sbin
linux-pam>     selinux      : disabled
linux-pam>     sysconfdir   : etc
linux-pam>     wrap_mode    : nodownload
linux-pam>     xtests       : false
```

`logind` is listed as `enabled`, so this should be fine. Bonus: We can now use the github fetcher too! I'll have to rerun the test, but this should be fine.
