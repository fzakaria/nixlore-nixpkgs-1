From: "belamu" <belamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump signal export to 3.2.2
Date: Tue, 26 Nov 2024 17:23:55 +0000
Message-ID: <353086.rc1858958692@nixpkgs.nixlore.dev>
In-Reply-To: <353086.rc1832647846@nixpkgs.nixlore.dev>
References: <353086@nixpkgs.nixlore.dev> <353086.rc1832647846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353086#discussion_r1858958692
X-GitHub-Login: belamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlcipher3/default.nix b/pkgs/development/python-modules/sqlcipher3/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    openssl
> +  ];
> +
> +  meta = with lib; {
> +    mainProgram = "sqlcipher3";
> +    homepage = "https://github.com/coleifer/sqlcipher3";
> +    description = "Python 3 bindings for SQLCipher";
> +    platforms = platforms.unix;

@phaer Sorry, I was not able to. Removing the meta line of course but the tests are more confusing for me.
What I figured out:
- tests for sqlcipher3 are supposed to be run [by calling `python tests/`](https://github.com/coleifer/sqlcipher3/blob/e2176211155d0cc0a6580a9d9788b84fd77ef254/.github/workflows/tests.yaml#L24C14-L24C27)
- the tests use `unittest` which is supposed to be [compatible](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-unittestcheckhook-using-unittestcheckhook) with `pytest`
- adding `nativeCheckInputs= [ pytestCheckHook ]; pytestFlagsArray = [ "tests/" ];` (and `pytestCheckHook` in the arguments at the top of `default.nix`) results in error because `tests` is not found
- the tar that is downloaded (in /nix/store/8232cdbi6vxb55l1hdvkk6f7xrf3p8np-sqlcipher3-0.5.4.tar.gz ) does not contain a directory `tests`
  - do we need to download a complete source?
- `pythonImportsCheck` seems to be needed for python packages that are imported. The imported modules are `datetime`, `time`, `collections.abc`. But to check them, they would need to be listed in the arguments at the top of `default.nix` I guess which seems unreasonable for standard modules. Not sure if the needed non-python-dependencies should be checked with `pythonImportsCheck`.

If you understand that better, I would be glad if you could fix this.
