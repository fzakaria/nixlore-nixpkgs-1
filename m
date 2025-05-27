From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit-tempdir.sh: optimize - execute checks in parallel
Date: Tue, 27 May 2025 09:14:16 +0000
Message-ID: <409327.c2911787755@nixpkgs.nixlore.dev>
In-Reply-To: <409327@nixpkgs.nixlore.dev>
References: <409327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409327#issuecomment-2911787755
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrote this but haven't run it on this PR yet.
```nix
with import ../../.. { };
let
  forbiddenReferenceScript = stdenv.mkDerivation {
    name = "forbidden-reference-script";
    dontUnpack = true;

    installPhase = ''
      mkdir -p $out/bin
      cat >> $out/bin/test-script.sh <<EOF
      #!/bin/sh
      :/build/
      EOF
      chmod +x $out/bin/test-script.sh

      # needed to trigger the audit
      cp $out/bin/test-script.sh $out/bin/.test-script.sh-wrapped

      if isScript $out/bin/test-script.sh; then
        echo "Script is valid"
      else
        echo "Script is invalid"
        exit 1
      fi
    '';
  };
  forbiddenLibraryReference = stdenv.mkDerivation {
    name = "forbidden-library-reference";
    dontUnpack = true;

    installPhase = ''
      mkdir -p $out/bin /build/lib
      echo "int myfunc(); int main() { return myfunc(); } int myfunc() { return 0; }" > test.c
      $CC -fPIC -shared -o /build/libmylib.so -x c <(echo "int myfunc() { return 0; }")
      $CC -fPIC -shared -o /build/lib/libmylib2.so -x c <(echo "int myfunc2() { return 0; }")
      $CC -o $out/bin/test-binary test.c -L/build -L/build/lib -Wl,-rpath=/build/lib -Wl,-rpath=/build -lmylib -lmylib2
    '';
  };
in
{
  inherit forbiddenReferenceScript forbiddenLibraryReference;
}
```
