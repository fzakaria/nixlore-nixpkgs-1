From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.pysaml2
Date: Fri, 27 Dec 2024 13:55:18 +0000
Message-ID: <367976.c2563725144@nixpkgs.nixlore.dev>
In-Reply-To: <367976@nixpkgs.nixlore.dev>
References: <367976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367976#issuecomment-2563725144
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the fix that upstream wants to do is pending for two years. Waiting for upstream to move on this may be overly optimistic.

Of course, you can skip the relevant tests (and then e.g. also skip some tests in synapse, because that has some failing tests too, currently).

```nix
      (final: prev: {
        python312 = prev.python312.overridee { # deliberate typo. don't copy this into your config blindly
          packageOverrides = final: prev: {
            pysaml2 = prev.pysaml2.overridePythonAttrs (orig: {
              disabledTests =
                orig.disabledTests
                ++ [
                  "test_encrypted_response_6"
                  "test_validate_cert_chains"
                  "test_validate_with_root_cert"
                ];
            });
          };
        };
        matrix-synapse-unwrapped = prev.matrix-synapse-unwrapped.overridePythonAttrs {doCheck = false;}; # todo skip right tests
      })
```

What I don't know is whether this results in a working and secure synapse…

What's the proper way forward here? Downgrade pyopenssl for pysaml2?
