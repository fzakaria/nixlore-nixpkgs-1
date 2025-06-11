From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtpms: 0.10.0 -> 0.10.1
Date: Wed, 11 Jun 2025 13:13:13 +0000
Message-ID: <415663.c2962662864@nixpkgs.nixlore.dev>
In-Reply-To: <415663@nixpkgs.nixlore.dev>
References: <415663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415663#issuecomment-2962662864
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke swtpm:

```
swtpm> FAIL: test_tpm2_avoid_da_lockout                                                                                 
swtpm> ================================                     
swtpm>                                                                                                                  
swtpm> Need to be root to run test with CUSE interface.                                                                 
swtpm> ==== Starting swtpm with interfaces socket+socket ====                                                           
swtpm> Error: Did not get expected result from TPM2_NV_Write                                                            
swtpm> expected:  80 01 00 00 00 0a 00 00 09 22                                                                         
swtpm> received:  80 01 00 00 00 0a 00 00 09 8e             
swtpm> _test_tpm2_avoid_da_lockout: line 17: 11905 Killed                  ${SWTPM_EXE} socket "$@" ${SWTPM_TEST_SECCOMP_OPT:+${SWTPM_TEST_SECCOMP_OPT}} --server "type=tcp,port=${SWTPM_SERVER_PORT}${swtpm_server_disconnect}" --ctrl "type=tcp,port=${SWTPM_CTRL_PORT}"                                  
swtpm> FAIL test_tpm2_avoid_da_lockout (exit status: 1)     
```
