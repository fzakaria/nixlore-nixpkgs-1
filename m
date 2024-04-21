From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sgx-sdk: 2.21 -> 2.23
Date: Sun, 21 Apr 2024 22:56:34 +0000
Message-ID: <283405.r2013547059@nixpkgs.nixlore.dev>
In-Reply-To: <283405@nixpkgs.nixlore.dev>
References: <283405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283405#pullrequestreview-2013547059
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, but there seems to some missing dynamic linking.
```
$ fd --no-ignore --hidden -L . result* --type x -x bash -c 'ldd {} >&/dev/null && ( ldd {} | grep -q " not found"  ) && ( echo {} ; ldd {} | grep " not found" )'
results/sgx-psw/aesm/aesm_service
	libCppMicroServices.so.4.0.0 => not found
	libutils.so => not found
	libipc.so => not found
	liboal.so => not found
results/sgx-psw/aesm/libdcap_quoteprov.so
	libsgx_default_qcnl_wrapper.so => not found
	liboal.so => not found
results/sgx-psw/aesm/libutils.so
	liboal.so => not found
results/sgx-psw/aesm/libsgx_default_qcnl_wrapper.so
	liboal.so => not found
results/sgx-psw/aesm/bundles/libecdsa_quote_service_bundle.so
	libCppMicroServices.so.4.0.0 => not found
	libutils.so => not found
	libsgx_qe3_logic.so => not found
	liboal.so => not found
results/sgx-psw/aesm/bundles/liblinux_network_service_bundle.so
	libCppMicroServices.so.4.0.0 => not found
	libutils.so => not found
	liboal.so => not found
results/sgx-psw/aesm/bundles/libepid_quote_service_bundle.so
	libCppMicroServices.so.4.0.0 => not found
	libutils.so => not found
	liburts_internal.so => not found
	liboal.so => not found
results/sgx-psw/aesm/bundles/libpce_service_bundle.so
	libCppMicroServices.so.4.0.0 => not found
	liboal.so => not found
	libsgx_pce_logic.so.1 => not found
results/sgx-psw/aesm/bundles/libquote_ex_service_bundle.so
	libCppMicroServices.so.4.0.0 => not found
	libutils.so => not found
	liboal.so => not found
results/sgx-psw/aesm/bundles/lible_launch_service_bundle.so
	libCppMicroServices.so.4.0.0 => not found
	libutils.so => not found
	liburts_internal.so => not found
	liboal.so => not found

$ nix-locate libutils.so
pgmodeler.out                                         0 s /nix/store/s7dm0l5ylvmv7d61572f7d331imj55xy-pgmodeler-1.1.2/lib/pgmodeler/libutils.so
pgmodeler.out                                         0 s /nix/store/s7dm0l5ylvmv7d61572f7d331imj55xy-pgmodeler-1.1.2/lib/pgmodeler/libutils.so.1
pgmodeler.out                                         0 s /nix/store/s7dm0l5ylvmv7d61572f7d331imj55xy-pgmodeler-1.1.2/lib/pgmodeler/libutils.so.1.0
pgmodeler.out                                   202,888 x /nix/store/s7dm0l5ylvmv7d61572f7d331imj55xy-pgmodeler-1.1.2/lib/pgmodeler/libutils.so.1.0.0

$ nix-locate libipc.so
wayfire.out                                     287,160 x /nix/store/3dp3hr5zqmbwm0bq222fk70kmanh0vrj-wayfire-0.8.1/lib/wayfire/libipc.so

```
I assume this is fine?

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
