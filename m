From: "nta" <nta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microsoft Edge fails to sync settings for work account
Date: Sun, 02 Mar 2025 14:01:41 +0000
Message-ID: <343401.c2692747174@nixpkgs.nixlore.dev>
In-Reply-To: <343401@nixpkgs.nixlore.dev>
References: <343401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343401#issuecomment-2692747174
X-GitHub-Login: nta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone [mentioned](https://bsky.app/profile/localcc.bsky.social/post/3ljflmdpoyc2a) @maeve-oake's [X.com thread](https://x.com/miaaowing/status/1891788032153415889) about this to me, here's the overlay I use to fix this - this happens as `libmip_*.so` a) has extra dependencies and b) embeds its own libssl so runs into certificate path issues:

```nix

      # overlay to fix microsoft edge sync w/ aad accounts
      # this only applies for amd64 systems (as edge is only for amd64), but aarch64 systems will silently ignore this
      microsoft-edge = prev.microsoft-edge.overrideAttrs (old:
        (
          let
            deps = [
              # extra dependencies for libmip_core/libmip_protection_sdk
              final.libsecret
              final.glib
              final.stdenv.cc.cc.lib
              final.libxml2
              final.libuuid
            ];
          in {
            rpath = old.rpath + ":" + lib.makeLibraryPath deps + ":" + lib.makeSearchPathOutput "lib" "lib64" deps;
            binpath = old.binpath + ":" + lib.makeBinPath deps;

            installPhase = (
              builtins.replaceStrings [ "--prefix XDG_" ] [
                ''--set SSL_CERT_FILE "${final.cacert}/etc/ssl/certs/ca-bundle.crt" --prefix XDG_''
              ] old.installPhase
            );
          }
      ));
```

I've not had the time to formally PR this, but someone _could_ derive a PR from such. Funnily, prior to https://github.com/NixOS/nixpkgs/commit/a84b92950926874954e6026b22927d23a4d59a80 cleaning up the `microsoft-edge` derivation, this changeset was _more_ complex as the MIP libraries would need to be explicitly added to the patch stage.
