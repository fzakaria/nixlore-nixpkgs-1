From: "RuiRojo" <RuiRojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica: `webdoc = false` is broken?
Date: Wed, 24 Dec 2025 08:09:12 +0000
Message-ID: <376429.c3689032165@nixpkgs.nixlore.dev>
In-Reply-To: <376429@nixpkgs.nixlore.dev>
References: <376429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376429#issuecomment-3689032165
X-GitHub-Login: RuiRojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding this to generic.nix before the `runHook postInstall` line seems to make it work for me.

```
docBundleDir="$TMPDIR/Unix/.bundle/Unix/Files"
    if [ -d "$docBundleDir" ]; then
      rm -rf "$out/libexec/Mathematica/Documentation"
      shopt -s nullglob
      for comp in Documentation Messages Usage Paclets Manifest; do
        for tarball in "$docBundleDir/''${comp}.M-LINUX-Documentation."*/contents.tar.xz; do
          tar -xJf "$tarball" -C "$out/libexec/Mathematica"
        done
      done
      shopt -u nullglob
    fi
```

(thank GPT 5.2)
