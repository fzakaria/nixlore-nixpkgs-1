From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdfium2: init at 4.30.1
Date: Sun, 19 Jan 2025 09:52:35 +0000
Message-ID: <374461.rc1921514835@nixpkgs.nixlore.dev>
In-Reply-To: <374461.patch.82ffb11a67fb@nixpkgs.nixlore.dev>
References: <374461@nixpkgs.nixlore.dev> <374461.patch.82ffb11a67fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374461#discussion_r1921514835
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdfium2/default.nix b/pkgs/development/python-modules/pypdfium2/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +        --replace-fail 'PdfiumVer.to_full(build)._asdict()' \
> +                       '{"major": 133, "minor": 0, "build": ${pdfiumVersion}, "patch": 1}'
> +    '';
> +  env.PDFIUM_PLATFORM = "system:${pdfiumVersion}";
> +
> +  nativeCheckInputs = [
> +    pytest
> +  ] ++ optional-dependencies.complete;

```suggestion
  nativeCheckInputs = [
    numpy
    pillow
    pytestCheckHook
  ];
```
