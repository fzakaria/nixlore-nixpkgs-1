From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cc-wrapper: add support for `strictflexarrays1` & `strictflexarrays3` hardening flags
Date: Mon, 26 May 2025 13:31:36 +0000
Message-ID: <400408.rc2107367932@nixpkgs.nixlore.dev>
In-Reply-To: <400408.rc2105865142@nixpkgs.nixlore.dev>
References: <400408@nixpkgs.nixlore.dev> <400408.rc2105865142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400408#discussion_r2107367932
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cc-wrapper/hardening.nix b/pkgs/test/cc-wrapper/hardening.nix
> @@ -421,6 +552,99 @@ nameDrvAfterAttrName (
> [...]
> +          env = {
> +            TEST_EXTRA_FLAGS = "-DBUFFER_DEF_SIZE=7";
> +          };
> +        }
> +      )
> +    );
> +
>      pieExplicitDisabled = brokenIf (stdenv.hostPlatform.isMusl && stdenv.cc.isClang) (

For clang. 

## `tests.hardeningFlags-clang.allExplicitDisabledPie`
```
/nix/store/dpx82dk9ncs8igknbynirq9np03y9s52-test-bin/bin/test-bin:
 Position Independent Executable: yes
 Stack protected: no, not found! (ignored)
 Fortify Source functions: no, only unprotected functions found! (ignored)
 Read-only relocations: yes
 Immediate binding: no, not found! (ignored)
 Stack clash protection: unknown, no -fstack-clash-protection instructions found
 Control flow integrity: no, not found! (ignored)
 Branch Protection: no, not found! (ignored)
ERROR: Expected hardening-check to fail, but it passed!
```

## `tests.hardeningFlags-clang.pieExplicitDisabled`

```
/nix/store/qfpr0mg2h676c5qa969my6mss2w40dcx-test-bin/bin/test-bin:
 Position Independent Executable: yes
 Stack protected: yes
 Fortify Source functions: yes
 Read-only relocations: yes
 Immediate binding: yes
 Stack clash protection: unknown, no -fstack-clash-protection instructions found
 Control flow integrity: no, not found! (ignored)
 Branch Protection: no, not found! (ignored)
ERROR: Expected hardening-check to fail, but it passed!
```
