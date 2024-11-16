From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskflow: init at 1.17.1
Date: Sat, 16 Nov 2024 17:16:25 +0000
Message-ID: <346698.rc1845107127@nixpkgs.nixlore.dev>
In-Reply-To: <346698.patch.94e32390e75e@nixpkgs.nixlore.dev>
References: <346698@nixpkgs.nixlore.dev> <346698.patch.94e32390e75e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346698#discussion_r1845107127
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deskflow/package.nix b/pkgs/by-name/de/deskflow/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +    hash = "sha256-cEKG9MwENbZqrfRdwiZtRWmIfRndrWUoaZQ5O7YRpBs=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace src/lib/deskflow/unix/AppUtilUnix.cpp \
> +      --replace-fail "/usr/share/X11/xkb/rules/evdev.xml" "${xkeyboard_config}/share/X11/xkb/rules/evdev.xml"
> +    substituteInPlace src/lib/gui/tls/TlsCertificate.cpp \
> +      --replace-fail "\"openssl\"" "\"${openssl.bin}/bin/openssl\""

```suggestion
      --replace-fail "\"openssl\"" "\"${lib.getBin openssl}/bin/openssl\""
```
