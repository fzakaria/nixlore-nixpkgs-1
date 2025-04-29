From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Tue, 29 Apr 2025 13:22:45 +0000
Message-ID: <397658.rc2066391380@nixpkgs.nixlore.dev>
In-Reply-To: <397658.patch.795f25b77353@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev> <397658.patch.795f25b77353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#discussion_r2066391380
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
> @@ -0,0 +1,215 @@
> [...]
> +      sed --regexp-extended --in-place '/(.dll|.dylib|.exe)/d' pyproject.toml
> +    ''
> +    + lib.optionalString stdenv.isDarwin ''
> +      sed --regexp-extended --in-place '/(.dll|.so|linux|.exe)/d' pyproject.toml
> +    ''
> +    + lib.optionalString (!enableRemoting) ''
> +      sed --regexp-extended --in-place '/(client_tcp|server_tcp)/d' pyproject.toml
> +    '';

Upstream should be nudged to not require these artifacts depending on the platform... Have you made an effort in that regard? Even if we'd decide to keep removing these lines ourselves, maybe it'd recommend at least for the darwin v.s linux. something like:

```nix
# Remove the other system's extension.
''
sed --regexp-extended --in-place '/\.(dll|${
  "linux" = "dylib";
  "darwin" = "so";
}.${stdenv.hostPlatform.system}|exe)/d' pyproject.toml
''
```

NOTE: Technically, a bit more sophisticated Nix function should be used here, since exe is always removed although Windows _is_ a supported platform.

In general, I'm very surprised upstream writes all of these extensions, and that you have to remove them because you want to build to a specific platform... I'd try to discuss this with upstream to make it easier for us and for others to build and distribute their software...
