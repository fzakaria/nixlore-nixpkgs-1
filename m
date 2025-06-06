From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netcap: init at 0.6.11
Date: Fri, 06 Jun 2025 21:59:04 +0000
Message-ID: <414553.rc2132954421@nixpkgs.nixlore.dev>
In-Reply-To: <414553.rc2132816471@nixpkgs.nixlore.dev>
References: <414553@nixpkgs.nixlore.dev> <414553.rc2132816471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414553#discussion_r2132954421
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netcap/ndpi_4_0.nix b/pkgs/by-name/ne/netcap/ndpi_4_0.nix
> @@ -0,0 +1,22 @@
> [...]
> +}:
> +ndpi.overrideAttrs (finalAttrs: {
> +  version = "4.0";
> +  src = fetchFromGitHub {
> +    owner = "ntop";
> +    repo = "nDPI";
> +    tag = finalAttrs.version;
> +    sha256 = "0snzvlracc6s7r2pgdn0jqcc7nxjxzcivsa579h90g5ibhhplv5x";

```diff
diff --git a/pkgs/by-name/ne/netcap/ndpi_4_0.nix b/pkgs/by-name/ne/netcap/ndpi_4_0.nix
index 791472b7d04b..018eabdf0440 100644
--- a/pkgs/by-name/ne/netcap/ndpi_4_0.nix
+++ b/pkgs/by-name/ne/netcap/ndpi_4_0.nix
@@ -12,7 +12,7 @@ ndpi.overrideAttrs (finalAttrs: {
     owner = "ntop";
     repo = "nDPI";
     tag = finalAttrs.version;
-    sha256 = "0snzvlracc6s7r2pgdn0jqcc7nxjxzcivsa579h90g5ibhhplv5x";
+    hash = "sha256-iXqvDMJsOXcg9YkqKFgInLLfH6j/HEp4bEaIl6dpVtc=";
   };
   configureScript = "./autogen.sh";
   nativeBuildInputs = (builtins.filter (x: x != autoreconfHook) finalAttrs.nativeBuildInputs) ++ [
```
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/d4zm1ai776dml44qf1axlhv1r9zfps4k-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./cmd
# github.com/dreadl0ck/go-dpi/modules/wrappers
nDPI_wrapper_impl.c: In function 'ndpiInitialize':
nDPI_wrapper_impl.c:60:44: error: 'ndpi_no_prefs' undeclared (first use in this function)
   60 |   ndpi_struct = ndpi_init_detection_module(ndpi_no_prefs);
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/d4zm1ai776dml44qf1axlhv1r9zfps4k-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./cmd
# github.com/dreadl0ck/go-dpi/modules/wrappers
nDPI_wrapper_impl.c: In function 'ndpiInitialize':
nDPI_wrapper_impl.c:60:44: error: 'ndpi_no_prefs' undeclared (first use in this function)
   60 |   ndpi_struct = ndpi_init_detection_module(ndpi_no_prefs);
      |                                            ^~~~~~~~~~~~~
nDPI_wrapper_impl.c:60:44: note: each undeclared identifier is reported only once for each function it appears in
nDPI_wrapper_impl.c:70:20: error: implicit declaration of function 'ndpi_detection_get_sizeof_ndpi_id_struct'; did you mean 'ndpi_detection_get_sizeof_ndpi_flow_struct'? [-Wimplicit-function-declaration]
   70 |   size_id_struct = ndpi_detection_get_sizeof_ndpi_id_struct();
      |                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                    ndpi_detection_get_sizeof_ndpi_flow_struct
nDPI_wrapper_impl.c: In function 'packet_processing':
nDPI_wrapper_impl.c:209:115: error: passing argument 6 of 'ndpi_detection_process_packet' from incompatible pointer type [-Wincompatible-pointer-types]
  209 |     ndpi_protocol detected = ndpi_detection_process_packet(ndpi_struct, ndpi_flow, (uint8_t *) iph, ipsize, time, src, dst);
      |                                                                                                                   ^~~
      |                                                                                                                   |
      |                                                                                                                   struct ndpi_id_struct *
In file included from /nix/store/dxi1qd4g3qszrf4h1774zkfqmpib8s3d-ndpi-4.0/include/ndpi/ndpi_main.h:35,
                 from nDPI_wrapper_impl.h:3,
                 from nDPI_wrapper_impl.c:18:
/nix/store/dxi1qd4g3qszrf4h1774zkfqmpib8s3d-ndpi-4.0/include/ndpi/ndpi_api.h:357:82: note: expected 'const struct ndpi_flow_input_info *' but argument is of type 'struct ndpi_id_struct *'
  357 |                                               const struct ndpi_flow_input_info *input_info);
      |                                               ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~
nDPI_wrapper_impl.c:209:30: error: too many arguments to function 'ndpi_detection_process_packet'
  209 |     ndpi_protocol detected = ndpi_detection_process_packet(ndpi_struct, ndpi_flow, (uint8_t *) iph, ipsize, time, src, dst);
      |                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/dxi1qd4g3qszrf4h1774zkfqmpib8s3d-ndpi-4.0/include/ndpi/ndpi_api.h:352:17: note: declared here
  352 |   ndpi_protocol ndpi_detection_process_packet(struct ndpi_detection_module_struct *ndpi_struct,
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
don't know why it can't be build by just changing the hash, but it doesn't work
