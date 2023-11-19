From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctr: init at 0.7.0. Also dependencies mplcursors and pypdfium2
Date: Sun, 19 Nov 2023 18:28:52 +0000
Message-ID: <265735.rc1398471834@nixpkgs.nixlore.dev>
In-Reply-To: <265735.patch.a21d9b3da0b6@nixpkgs.nixlore.dev>
References: <265735@nixpkgs.nixlore.dev> <265735.patch.a21d9b3da0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265735#discussion_r1398471834
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdfium2/bin.nix b/pkgs/development/python-modules/pypdfium2/bin.nix
> @@ -0,0 +1,147 @@
> [...]
> +    in
> +      assert lib.length jsonList == 4;
> +      assert lib.all lib.isInt jsonList;
> +      jsonList;
> +  pdfiumVersion_major = lib.elemAt parsedNumericVersionComponents 0;
> +  pdfiumVersion_minor = lib.elemAt parsedNumericVersionComponents 1;
> +  pdfiumVersion_build = lib.elemAt parsedNumericVersionComponents 2;
> +  pdfiumVersion_patch = lib.elemAt parsedNumericVersionComponents 3;

```suggestion
  pdfiumVersion.major = lib.elemAt parsedNumericVersionComponents 0;
  pdfiumVersion.minor = lib.elemAt parsedNumericVersionComponents 1;
  pdfiumVersion.build = lib.elemAt parsedNumericVersionComponents 2;
  pdfiumVersion.patch = lib.elemAt parsedNumericVersionComponents 3;
```
