From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zdns: 2024-04-09-unstable -> 2.0.0
Date: Tue, 04 Feb 2025 11:18:50 +0000
Message-ID: <379184.c2633606742@nixpkgs.nixlore.dev>
In-Reply-To: <379184@nixpkgs.nixlore.dev>
References: <379184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379184#issuecomment-2633606742
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not able to build this on ˋx86_64-linuxˋ.
ˋˋˋ
error: builder for '/nix/store/d5qj21wfxvimm05cildaaaylkzl7xri4-zdns-2.0.0.drv' failed with exit code 1;
       last 25 log lines:
       > Running phase: checkPhase
       > --- FAIL: TestConvertNameServerStringToNameServer (0.00s)
       >     --- FAIL: TestConvertNameServerStringToNameServer/Domain_Name_as_Name_Server,_both_IPv4_and_v6 (0.00s)
       >         worker_manager_test.go:56:
       >               Error Trace:    /build/source/src/cli/worker_manager_test.go:56
       >                Error:          Expected nil, but got: &errors.errorString{s:"could not resolve name server: one.one.one.one"}
       >                 Test:           TestConvertNameServerStringToNameServer/Domain_Name_as_Name_Server,_both_IPv4_and_v6
       >     --- FAIL: TestConvertNameServerStringToNameServer/Domain_Name_as_Name_Server,_just_IPv4 (0.00s)
       >         worker_manager_test.go:62:
       >                  Error Trace:    /build/source/src/cli/worker_manager_test.go:62
       >                Error:          Expected nil, but got: &errors.errorString{s:"could not resolve name server: one.one.one.one"}
       >                 Test:           TestConvertNameServerStringToNameServer/Domain_Name_as_Name_Server,_just_IPv4
       >     --- FAIL: TestConvertNameServerStringToNameServer/Domain_Name_as_Name_Server,_just_IPv6 (0.00s)
       >         worker_manager_test.go:68:
       >                 Error Trace:    /build/source/src/cli/worker_manager_test.go:68
       >                Error:          Expected nil, but got: &errors.errorString{s:"could not resolve name server: one.one.one.one"}
       >                 Test:           TestConvertNameServerStringToNameServer/Domain_Name_as_Name_Server,_just_IPv6
       >     --- FAIL: TestConvertNameServerStringToNameServer/Domain_Name_as_Name_Server,_port_provided (0.00s)
       >         worker_manager_test.go:74:
       >                     Error Trace:    /build/source/src/cli/worker_manager_test.go:74
       >                Error:          Expected nil, but got: &errors.errorString{s:"could not resolve name server: one.one.one.one:2345"}
       >                    Test:           TestConvertNameServerStringToNameServer/Domain_Name_as_Name_Server,_port_provided
       > FAIL
       > FAIL   github.com/zmap/zdns/src/cli    0.010s
       > FAIL
ˋˋˋ
I think the tests should be disabled because they need internet access.
