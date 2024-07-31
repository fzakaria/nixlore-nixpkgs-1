From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Wed, 31 Jul 2024 07:43:31 +0000
Message-ID: <305538.rc1698053394@nixpkgs.nixlore.dev>
In-Reply-To: <305538.patch.7a020d9dc330@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.patch.7a020d9dc330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1698053394
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyrus-imapd/package.nix b/pkgs/by-name/cy/cyrus-imapd/package.nix
> @@ -0,0 +1,208 @@
> [...]
> +
> +    # Darwin doesn't have libuuid, try to build without it
> +    # fix for https://github.com/cyrusimap/cyrus-imapd/issues/3893
> +    substituteInPlace perl/imap/Makefile.PL.in \
> +      --replace-fail  '"$LIB_SASL' '"-L${lib.getLib zlib}/lib ${
> +        lib.optionalString (!stdenv.isDarwin) "-L${lib.getLib libuuid}/lib"
> +      } -L${lib.getLib cyrus_sasl}/lib -L${lib.getLib pcre2}/lib -lpcre2-posix $LIB_SASL'
> +    substituteInPlace perl/sieve/managesieve/Makefile.PL.in \

Kind of hard to read. Maybe do something like this?
```nix
postPatch = 
  let 
    managesieveLibs = 
      [ 
        zlib 
        cyrus_sasl 
      ]
      ++ lib.optional (!stdenv.isDarwin) libuuid;
    imapLibs = managesieveLibs ++ [ pcre2 ];
    mkLibsString = lib.strings.concatMapStringsSep " " (l: "-L${lib.getLib l}/lib");
  in
    ''
      ...
      substituteInPlace perl/imap/Makefile.PL.in \
        --replace-fail  '"$LIB_SASL' '"${mkLibsString imapLibs} -lpcre2-posix $LIB_SASL'
      substituteInPlace perl/sieve/managesieve/Makefile.PL.in \
        --replace-fail  '"$LIB_SASL' '"${mkLibsString managesieveLibs} $LIB_SASL'
    '';
```
