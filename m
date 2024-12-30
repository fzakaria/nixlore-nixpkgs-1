From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.pysaml2
Date: Mon, 30 Dec 2024 05:16:27 +0000
Message-ID: <367976.c2565035465@nixpkgs.nixlore.dev>
In-Reply-To: <367976@nixpkgs.nixlore.dev>
References: <367976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367976#issuecomment-2565035465
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@artemislena I sure would like to know that too. I'm currently using the sledgehammer option of stubbing out pysaml2, but I don't understand why its necessary, as pysaml2 is already an optional dependency and I don't have the [config option](https://github.com/NixOS/nixpkgs/blob/634fd46801442d760e09493a794c4f15db2d0cbb/nixos/modules/services/matrix/synapse.nix#L84) that would add the relevant extra.

For reference, my current overlay:

```nix
      (final: prev: {
        python312 = prev.python312.override {
          packageOverrides = final: prev: {
            pysaml2 = final.toPythonModule final.emptyDirectory;
          };
        };
        matrix-synapse-unwrapped = prev.matrix-synapse-unwrapped.overrideAttrs (old: {
          postPatch = (old.postPatch or "") + ''
            substituteInPlace tests/storage/databases/main/test_events_worker.py --replace-fail \
            $'    def test_recovery(' \
            $'    from tests.unittest import skip_unless\n'\
            $'    @skip_unless(False, "broken")\n'\
            $'    def test_recovery('
          '';
        });
      })
```

(See also #369303)
