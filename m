From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resonance: init at 0-unstable-2023-06-06
Date: Wed, 31 Jan 2024 11:55:47 +0000
Message-ID: <285241.rc1472718653@nixpkgs.nixlore.dev>
In-Reply-To: <285241.rc1472701706@nixpkgs.nixlore.dev>
References: <285241@nixpkgs.nixlore.dev> <285241.rc1472701706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285241#discussion_r1472718653
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resonance/package.nix b/pkgs/by-name/re/resonance/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    gst-plugins-bad
> +    gst-plugins-base
> +    gst-plugins-good
> +    gstreamer
> +  ]);
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/resonance --prefix PYTHONPATH : ${python3.pkgs.makePythonPath (with python311Packages; [ tqdm mutagen loguru ])}

Okay, it seems the current derivation is already wrapping twice. So maybe we'd not introduce more wrappers.

Let's add wrapper args to the existing gapps wrapper hook instead:
```nix
preFixup = ''
  gappsWrapperArgs+=(--prefix PYTHONPATH : ${..})
''
```
