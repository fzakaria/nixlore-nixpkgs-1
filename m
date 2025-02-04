From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zdns: 2024-04-09-unstable -> 2.0.0
Date: Tue, 04 Feb 2025 13:36:12 +0000
Message-ID: <379184.c2633969351@nixpkgs.nixlore.dev>
In-Reply-To: <379184@nixpkgs.nixlore.dev>
References: <379184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379184#issuecomment-2633969351
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I am not able to build this on ˋx86_64-linuxˋ. ˋˋˋ error: builder for '/nix/store/d5qj21wfxvimm05cildaaaylkzl7xri4-zdns-2.0.0.drv' failed with exit code 1; last 25 log lines: > Running phase: checkPhase > --- FAIL: TestConvertNameServerStringToNameServer (0.00s) > --- FAIL: TestConvertNameServerStringToNameServer/Domain_Name_as_Name_Server,_both_IPv4_and_v6 (0.00s) > worker_manager_test.go:56: > Error Trace: /build/source/src/cli/worker_manager_test.go:56 > Error: Expected nil, but got: &errors.errorString{s:"could not resolve name server: one.one.one.one"} > Test: TestConvertNameServerStringToNameServer/Domain_Name_as_Name_Server,_both_IPv4_and_v6 > --- FAIL: TestConvertNameServerStringToNameServer/Domain_Name_as_Name_Server,_just_IPv4 (0.00s) > worker_manager_test.go:62: > Error Trace: /build/source/src/cli/worker_manager_test.go:62 > Error: Expected nil, but got: &errors.errorString{s:"could not resolve name server: one.one.one.one"} > Test: TestConvertNameServerStringToNameServer/Domain_Name_as_Name_Server,_just_IPv4 > --- FAIL: TestConvertNameServerStringToNameServer/Domain_Name_as_Name_Server,_just_IPv6 (0.00s) > worker_manager_test.go:68: > Error Trace: /build/source/src/cli/worker_manager_test.go:68 > Error: Expected nil, but got: &errors.errorString{s:"could not resolve name server: one.one.one.one"} > Test: TestConvertNameServerStringToNameServer/Domain_Name_as_Name_Server,_just_IPv6 > --- FAIL: TestConvertNameServerStringToNameServer/Domain_Name_as_Name_Server,_port_provided (0.00s) > worker_manager_test.go:74: > Error Trace: /build/source/src/cli/worker_manager_test.go:74 > Error: Expected nil, but got: &errors.errorString{s:"could not resolve name server: one.one.one.one:2345"} > Test: TestConvertNameServerStringToNameServer/Domain_Name_as_Name_Server,_port_provided > FAIL > FAIL github.com/zmap/zdns/src/cli 0.010s > FAIL ˋˋˋ I think the tests should be disabled because they need internet access.
> 
> Ah, good to hear that I'm not the only one… I thought it was some weird problem with my local DNS resolver, but it seems to be a general problem.
> 
> I agree that tests should not depend on internet access in general, I'll file an upstream bug.

I believe we typically disable any tests in nixpkgs that require internet because the sandbox restricts access. I don't necessarily agree that it is an upstream bug.
