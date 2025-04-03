From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tpm2-psk11: disabling fapi no longer functions
Date: Thu, 03 Apr 2025 10:05:28 +0000
Message-ID: <391669.c2775173914@nixpkgs.nixlore.dev>
In-Reply-To: <391669@nixpkgs.nixlore.dev>
References: <391669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391669#issuecomment-2775173914
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating, I've also been seeing errors related to fapi and tpm2, but I don't know if it's related to this issue:

```
ssh-keygen -D /run/current-system/sw/lib/libtpm2_pkcs11.so
WARNING:fapi:src/tss2-fapi/ifapi_io.c:339:ifapi_io_check_create_dir() Directory /nix/store/lc5fyzn4kxw5aaprmf888icjnn3d40hr-tpm2-tss-4.1.3/var/lib/tpm2-tss/system/keystore/policy does not exist, creating
ERROR:fapi:src/tss2-fapi/ifapi_helpers.c:1055:create_dirs() mkdir not possible: -1 /nix/store/lc5fyzn4kxw5aaprmf888icjnn3d40hr-tpm2-tss-4.1.3/var/lib/tpm2-tss/system/keystore/policy
ERROR:fapi:src/tss2-fapi/ifapi_helpers.c:1082:ifapi_create_dirs() ErrorCode (0x0006000b) Create directories for /nix/store/lc5fyzn4kxw5aaprmf888icjnn3d40hr-tpm2-tss-4.1.3/var/lib/tpm2-tss/system/keystore/policy
ERROR:fapi:src/tss2-fapi/ifapi_io.c:342:ifapi_io_check_create_dir() ErrorCode (0x0006000b) Directory /nix/store/lc5fyzn4kxw5aaprmf888icjnn3d40hr-tpm2-tss-4.1.3/var/lib/tpm2-tss/system/keystore/policy can't be created.
ERROR:fapi:src/tss2-fapi/ifapi_policy_store.c:115:ifapi_policy_store_initialize() ErrorCode (0x0006000b) Policy directory /nix/store/lc5fyzn4kxw5aaprmf888icjnn3d40hr-tpm2-tss-4.1.3/var/lib/tpm2-tss/system/keystore/policy can't be created.
ERROR:fapi:src/tss2-fapi/api/Fapi_Initialize.c:218:Fapi_Initialize_Finish() ErrorCode (0x0006000b) Keystore could not be initialized.
WARNING: Listing FAPI token objects failed: "fapi:A parameter has a bad value"
Please see https://github.com/tpm2-software/tpm2-pkcs11/blob/1.9.1/docs/FAPI.md for more details
WARNING: FAPI backend was not initialized.
ERROR:tcti:src/tss2-tcti/tctildr.c:477:tctildr_init_context_data() Failed to instantiate TCTI
ERROR: Could not initialize tpm ctx: 0x5
ERROR: Getting tokens from esysdb backend failed.
C_Initialize for provider /run/current-system/sw/lib/libtpm2_pkcs11.so failed: 5
cannot read public key from pkcs11
```
