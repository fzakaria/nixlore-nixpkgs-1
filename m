From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.numpy test failure: AssertionError: Arrays are not almost equal up to 2 ULP (max difference is 3 ULP)
Date: Sun, 09 Feb 2025 02:57:42 +0000
Message-ID: <275626.c2646041230@nixpkgs.nixlore.dev>
In-Reply-To: <275626@nixpkgs.nixlore.dev>
References: <275626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275626#issuecomment-2646041230
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fwiw I work around this by setting:
> 
> numpy = python-prev.numpy.overridePythonAttrs (oldAttrs: {
>                                                    disabledTests = oldAttrs.disabledTests ++ ["test_umath_accuracy" "TestAccuracy::test_validate_transcendentals" "test_validate_transcendentals"];
>                                                  });

If you run into this, I think it is likely that your scipy is broken in a very similar way. Here are both my overrides

```
numpy_2 = pyPrev.numpy_2.overridePythonAttrs (old: {
  disabledTests = old.disabledTests ++ final.lib.optionals (final.stdenv.hostPlatform ? gcc.arch) [
    "test_validate_transcendentals"
  ];
});

scipy = pyPrev.scipy.overridePythonAttrs (old: {
  disabledTests = old.disabledTests ++ final.lib.optionals (final.stdenv.hostPlatform ? gcc.arch) [
    "hyp2f1_test_case42"
  ];
});
```
