From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsm-client: 8.1.23.0 -> 8.1.24.0
Date: Tue, 01 Oct 2024 19:16:08 +0000
Message-ID: <345039.c2386770373@nixpkgs.nixlore.dev>
In-Reply-To: <345039@nixpkgs.nixlore.dev>
References: <345039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345039#issuecomment-2386770373
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `env -i ldd` gives me
>
> ```
> results/tsm-client/dsm_dir/plugins/netappmgm/libssl.so.3: /nix/store/a54g4lwm3wgzz0y9k9f6cd37ijhdnybq-tsm-client-8.1.24.0-unwrapped/opt/tivoli/tsm/client/api/bin64/libcrypto.so.3: version `OPENSSL_3.3.0' not found (required by results/tsm-client/dsm_dir/plugins/netappmgm/libssl.so.3)
> results/tsm-client/dsm_dir/plugins/netappmgm/libcurl.so: /nix/store/a54g4lwm3wgzz0y9k9f6cd37ijhdnybq-tsm-client-8.1.24.0-unwrapped/opt/tivoli/tsm/client/api/bin64/libssl.so.3: version `OPENSSL_3.2.0' not found (required by results/tsm-client/dsm_dir/plugins/netappmgm/libcurl.so)
> results/tsm-client/opt/tivoli/tsm/client/ba/bin/plugins/netappmgm/libcurl.so: /nix/store/a54g4lwm3wgzz0y9k9f6cd37ijhdnybq-tsm-client-8.1.24.0-unwrapped/opt/tivoli/tsm/client/api/bin64/libssl.so.3: version `OPENSSL_3.2.0' not found (required by results/tsm-client/opt/tivoli/tsm/client/ba/bin/plugins/netappmgm/libcurl.so)
> results/tsm-client/opt/tivoli/tsm/client/ba/bin/plugins/netappmgm/libssl.so.3: /nix/store/a54g4lwm3wgzz0y9k9f6cd37ijhdnybq-tsm-client-8.1.24.0-unwrapped/opt/tivoli/tsm/client/api/bin64/libcrypto.so.3: version `OPENSSL_3.3.0' not found (required by results/tsm-client/opt/tivoli/tsm/client/ba/bin/plugins/netappmgm/libssl.so.3)
> ```
>
> Is this expected?

Uh-ou .. no, I didn't expect that.  This is new, but it doesn't affect core functionality.  It seems they changed something about their ssl libraries.

I played around a bit with openssl and patchelf and finally managed to patch these incompatibility messages away with this patch:

patch
```diff
diff --git i/pkgs/by-name/ts/tsm-client/package.nix w/pkgs/by-name/ts/tsm-client/package.nix
index bf65c8d0cadc..d9850f1934e7 100644
--- i/pkgs/by-name/ts/tsm-client/package.nix
+++ w/pkgs/by-name/ts/tsm-client/package.nix
@@ -14,6 +14,7 @@
 , jdk  # Java GUI (needed for `enableGui`)
 , buildEnv
 , makeWrapper
+, openssl_3_3
 , enableGui ? false  # enables Java GUI `dsmj`
 # path to `dsm.sys` configuration files
 , dsmSysCli ? "/etc/tsm-client/cli.dsm.sys"
@@ -161,6 +162,16 @@ let
       do
         ln --symbolic --force --no-target-directory "$out$(readlink "$link")" "$link"
       done
+      autoPatchelf -- $out
+    '';
+
+    dontAutoPatchelf = true;
+
+    postFixup = ''
+      for so in $out/opt/tivoli/tsm/client/ba/bin/plugins/netappmgm/{libssl.so.3,libcurl.so}
+      do
+        patchelf --set-rpath "${lib.makeLibraryPath [ openssl_3_3 ]}:$(patchelf --print-rpath $so)" $so
+      done
     '';
   });
```
However, I'm reluctant to adding this code to the pull request (that's why I'm documenting it here instead):

Those libraries seem to be related to some "NetApp" connectivity.  I'm not using this and I cannot judge if that is improved or otherwise changed in any way by the patch above.  I suspect that IBM's itention here is that those libraries are linked *within* the package and something went wrong ... and is hopefully fixed in the next release.  If the patch above is applied, it might break whatever those libraries attempt to accomplish with the next update.

Therefore I suggest to not touch this now and wait if a user of the NetApp functionality comes up with a bug report.  Then, with the help of that user, we should be able to find a sustainable solution.

What do you think about this, @pbsds ?
