From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Sun, 12 May 2024 00:56:43 +0000
Message-ID: <305538.rc1597529537@nixpkgs.nixlore.dev>
In-Reply-To: <305538.patch.7a020d9dc330@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.patch.7a020d9dc330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1597529537
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyrus-imapd/package.nix b/pkgs/by-name/cy/cyrus-imapd/package.nix
> @@ -0,0 +1,203 @@
> [...]
> +    substituteInPlace cunit/command.testc \
> +      --replace-fail /usr/bin/touch ${coreutils}/bin/touch \
> +      --replace-fail /bin/echo ${coreutils}/bin/echo \
> +      --replace-fail /usr/bin/tr ${coreutils}/bin/tr \
> +      --replace-fail /bin/sh ${stdenv.shell}
> +
> +    # libuuid on darwin isn't exist, try to build without it
> +    # fix https://github.com/cyrusimap/cyrus-imapd/issues/3893

```suggestion
    # Darwin doesn't have libuuid, try to build without it
    # fix for https://github.com/cyrusimap/cyrus-imapd/issues/3893
```
