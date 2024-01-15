From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitrokey-app2: 2.1.4 -> 2.1.5
Date: Mon, 15 Jan 2024 07:35:04 +0000
Message-ID: <280713.rc1452010050@nixpkgs.nixlore.dev>
In-Reply-To: <280713.patch.8369a3495d8b@nixpkgs.nixlore.dev>
References: <280713@nixpkgs.nixlore.dev> <280713.patch.8369a3495d8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280713#discussion_r1452010050
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nitrokey-app2/default.nix b/pkgs/tools/security/nitrokey-app2/default.nix
> @@ -1,58 +1,47 @@
> [...]
> -    pyqt5-stubs
> +    pyside6
>      qt-material
>    ];
>  
> -  preFixup = ''
> -    wrapQtApp "$out/bin/nitrokeyapp" \
> -      --set-default CRYPTOGRAPHY_OPENSSL_NO_LEGACY 1

We should still set `CRYPTOGRAPHY_OPENSSL_NO_LEGACY` to 1 in the wrapper script. Otherwise running the binary fails with `RuntimeError: OpenSSL 3.0's legacy provider failed to load. This is a fatal error by default, but cryptography supports running without legacy algorithms by setting the environment variable CRYPTOGRAPHY_OPENSSL_NO_LEGACY. If you did not expect this error, you have likely made a mistake with your OpenSSL configuration.`
