From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teller: 1.5.6 -> 2.0.7
Date: Tue, 28 May 2024 14:51:12 +0000
Message-ID: <314308.rc1617400958@nixpkgs.nixlore.dev>
In-Reply-To: <314308.rc1617383420@nixpkgs.nixlore.dev>
References: <314308@nixpkgs.nixlore.dev> <314308.rc1617383420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314308#discussion_r1617400958
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/teller/default.nix b/pkgs/development/tools/teller/default.nix
> @@ -1,70 +1,57 @@
> [...]
> -    fi
> +  doCheck = false;
>  
> -    runHook postCheck
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/teller --version 2>&1 | grep ${version};
>    '';

Yes what I meant was to replace what is currently in fca39cfa44c472e644a318acee872da33c2985ce at https://github.com/NixOS/nixpkgs/blob/fca39cfa44c472e644a318acee872da33c2985ce/pkgs/development/tools/teller/default.nix#L38-L43

with

```nix
  doCheck = true;
  
  checkPhase = ''
  '';

  passthru.tests.version = testers.versionCheck { package = pname; };
```

because currently doCheck is set to false while doInstallCheck is set to true due to the issue mentioned [in the OP](https://github.com/NixOS/nixpkgs/pull/314308#issue-2315633699)

> As [noted in the docs](https://github.com/tellerops/teller/blame/04f099a56105e83d01f2fe30c84a5fc06d7183c9/README.md#L329-L335), the test suite depends on node and docker. It was disabled in favor of a simpler installCheckPhase.

However, I think to use your proposed `passthru.tests.version`, we would need doCheck set to true and there would be no more need for the existing installCheckPhase. Let me know if I'm misunderstanding how `passthru.tests.version` would work in this case.

Other options might be:
1. these are good reasons to leave as is in fca39cfa44c472e644a318acee872da33c2985ce .
2. filter through test by test in the upstream package to eliminate those that might require network requests or other functionality that might not be available in the nix sandbox.
