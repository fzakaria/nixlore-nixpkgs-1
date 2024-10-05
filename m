From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evil-winrm: fix build, updated all dependencies, fixes StringIO issue
Date: Sat, 05 Oct 2024 10:48:05 +0000
Message-ID: <345974.c2395015976@nixpkgs.nixlore.dev>
In-Reply-To: <345974@nixpkgs.nixlore.dev>
References: <345974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345974#issuecomment-2395015976
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SanderShark darwin build fails due to ffi compilation issue ( as per https://github.com/NixOS/nixpkgs/pull/345974/checks?check_run_id=31112179751 )

updating ffi fixes the issue,

using something like this https://github.com/NixOS/nixpkgs/commit/345f39cf2bba61369ee43480f169a4e4dc77758c

```
 uname -a
Darwin admins-iMac-Pro.local 22.6.0 Darwin Kernel Version 22.6.0: Wed Jul 31 21:42:48 PDT 2024; root:xnu-8796.141.3.707.4~1/RELEASE_X86_64 x86_64
admin@admins-iMac-Pro nixpkgs % ./result/bin/evil-winrm 
                                        
Evil-WinRM shell v3.5
                                        
Error: missing argument: ip, user

Usage: evil-winrm -i IP -u USER [-s SCRIPTS_PATH] [-e EXES_PATH] [-P PORT] [-p PASS] [-H HASH] [-U URL] [-S] [-c PUBLIC_KEY_PATH ] [-k PRIVATE_KEY_PATH ] [-r REALM] [--spn SPN_PREFIX] 
```
