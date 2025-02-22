From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tpm2-pkcs11: 1.9.0 -> 1.9.1 + adopt
Date: Sat, 22 Feb 2025 23:01:49 +0000
Message-ID: <378737.c2676439294@nixpkgs.nixlore.dev>
In-Reply-To: <378737@nixpkgs.nixlore.dev>
References: <378737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378737#issuecomment-2676439294
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With or without the patchelf and preConfigure, this is the first failure...
```
+ openssl genpkey -provider tpm2 -algorithm RSA -pkeyopt parent:0x81000000 -pkeyopt bits:2048 -out /build/tmp.hSckHjo1KO/tss2-rsa-2048.pem
ERROR:tcti:src/tss2-tcti/tctildr.c:477:tctildr_init_context_data() Failed to instantiate TCTI 
genpkey: unable to load provider tpm2
Hint: use -provider-path option or OPENSSL_MODULES environment variable.
40D771F7FF7F0000:error:40000006:lib(128)::reason(6)::-1:655381 tcti:Functionality not supported
40D771F7FF7F0000:error:078C0105:common libcrypto routines:provider_init:init fail:crypto/provider_core.c:969:name=tpm2
++ onerror
++ echo 'openssl genpkey -provider tpm2 -algorithm RSA -pkeyopt "parent:$handle" -pkeyopt bits:2048 -out "$tempdir/tss2-rsa-2048.pem" on line 101 failed: 1'
openssl genpkey -provider tpm2 -algorithm RSA -pkeyopt "parent:$handle" -pkeyopt bits:2048 -out "$tempdir/tss2-rsa-2048.pem" on line 101 failed: 1
++ exit 1
+ cleanup
+ rm -rf /build/tmp.hSckHjo1KO
/P_RSA/HS:/P_RSA/HS/SRK:/P_RSA/HN:/P_RSA/LOCKOUT:/P_RSA/HE:/P_RSA/HE/EKExecution of ./test/integration/ptool-link.sh.nosetup failed: 1
FAIL test/integration/ptool-link.sh.nosetup (exit status: 1)
```
Then here's one of the next:
```
++ tpm2_ptool export --id=14 --userpin=myuserpin --path=/tmp/tpm_simulator_HmbQ6u
ERROR:tcti:src/tss2-tcti/tctildr.c:477:tctildr_init_context_data() Failed to instantiate TCTI 
Traceback (most recent call last):
  File "<frozen runpy>", line 198, in _run_module_as_main
  File "<frozen runpy>", line 88, in _run_code
  File "/build/source/tools/tpm2_pkcs11/tpm2_ptool.py", line 30, in <module>
    main()
  File "/build/source/tools/tpm2_pkcs11/tpm2_ptool.py", line 26, in main
    commandlet.init('A tool for manipulating the tpm2-pkcs11 database')
  File "/build/source/tools/tpm2_pkcs11/command.py", line 117, in init
    commandlet.get()[d['which']](d)
  File "/build/source/tools/tpm2_pkcs11/commandlets_keys.py", line 837, in __call__
    Export.export(db, object_id, pin, is_so_pin, args['hierarchy_auth'], args['format'], output_prefix)
  File "/build/source/tools/tpm2_pkcs11/commandlets_keys.py", line 758, in export
    handler[cka_class](db, obj, pin, is_so_pin, hierarchyauth, format, output_prefix)
  File "/build/source/tools/tpm2_pkcs11/commandlets_keys.py", line 727, in _handle_tpm_key
    dump_tsspem(db, obj, pin, is_so_pin, output_prefix)               
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/tools/tpm2_pkcs11/utils.py", line 536, in dump_tsspem
    with ESAPI(os.getenv('TPM2TOOLS_TCTI', None)) as e:
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/pgck9vwrs0xg3k7skm5qi2316jirq8k1-python3-3.12.8-env/lib/python3.12/site-packages/tpm2_pytss/ESAPI.py", line 123, in __init__
    tcti = TCTILdr.parse(tcti)
           ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/pgck9vwrs0xg3k7skm5qi2316jirq8k1-python3-3.12.8-env/lib/python3.12/site-packages/tpm2_pytss/TCTILdr.py", line 54, in parse
    return cls(name, conf)
           ^^^^^^^^^^^^^^^
  File "/nix/store/pgck9vwrs0xg3k7skm5qi2316jirq8k1-python3-3.12.8-env/lib/python3.12/site-packages/tpm2_pytss/TCTILdr.py", line 29, in __init__
    _chkrc(lib.Tss2_TctiLdr_Initialize_Ex(name, conf, self._ctx_pp))
  File "/nix/store/pgck9vwrs0xg3k7skm5qi2316jirq8k1-python3-3.12.8-env/lib/python3.12/site-packages/tpm2_pytss/internal/utils.py", line 176, in _chkrc
    raise TSS2_Exception(rc)
tpm2_pytss.TSS2_Exception.TSS2_Exception: tcti:Functionality not supported
+ yaml_14=
Failed to run the setup script
/P_RSA/HN:/P_RSA/LOCKOUT:/P_RSA/HS:/P_RSA/HS/SRK:/P_RSA/HE:/P_RSA/HE/EKExecution of ./test/integration/pkcs-find-objects.int failed: 1
FAIL test/integration/pkcs-find-objects.int (exit status: 1)
```
