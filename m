From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Thu, 09 May 2024 22:34:57 +0000
Message-ID: <305538.rc1596061027@nixpkgs.nixlore.dev>
In-Reply-To: <305538.patch.7a020d9dc330@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.patch.7a020d9dc330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1596061027
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyrus-imapd/package.nix b/pkgs/by-name/cy/cyrus-imapd/package.nix
> @@ -0,0 +1,192 @@
> [...]
> +
> +    echo ${version} > VERSION
> +
> +    substituteInPlace cunit/command.testc \
> +      --replace-warn "/usr/bin/touch" "${coreutils}/bin/touch" \
> +      --replace-warn "/bin/echo" "${coreutils}/bin/echo" \
> +      --replace-warn "/usr/bin/tr" "${coreutils}/bin/tr" \
> +      --replace-warn "/bin/sh" "${stdenv.shell}"

None of these quotes are necessary
```suggestion
      --replace-warn /usr/bin/touch ${coreutils}/bin/touch \
      --replace-warn /bin/echo ${coreutils}/bin/echo \
      --replace-warn /usr/bin/tr ${coreutils}/bin/tr \
      --replace-warn /bin/sh ${stdenv.shell}
```
