From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext: 0.22.5 -> 0.25
Date: Mon, 23 Jun 2025 15:49:07 +0000
Message-ID: <405793.c2997003375@nixpkgs.nixlore.dev>
In-Reply-To: <405793@nixpkgs.nixlore.dev>
References: <405793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405793#issuecomment-2997003375
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the following to `pkgs/development/libraries/gettext/default.nix` does fix the build of `html2text`.

```nix
  # *.m4 was installed into $out/share/gettext/m4 since gettext 0.24.1
  # the following restores the old behavior
  postInstall = ''
    ln -s $out/share/gettext/m4 $out/share/aclocal
  '';
```

Upstream seems strongly against this though: https://savannah.gnu.org/support/?111238#comment2
