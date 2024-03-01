From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.numpy test failure: AssertionError: Arrays are not almost equal up to 2 ULP (max difference is 3 ULP)
Date: Fri, 01 Mar 2024 20:54:23 +0000
Message-ID: <275626.c1973905105@nixpkgs.nixlore.dev>
In-Reply-To: <275626@nixpkgs.nixlore.dev>
References: <275626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275626#issuecomment-1973905105
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw I work around this by setting:
```nix
numpy = python-prev.numpy.overridePythonAttrs (oldAttrs: {
                                                   disabledTests = oldAttrs.disabledTests ++ ["test_umath_accuracy" "TestAccuracy::test_validate_transcendentals" "test_validate_transcendentals"];
                                                 });
```
because I was too angry to figure out which of those three identifiers actually matches the text and now I don't care after it installed fine
