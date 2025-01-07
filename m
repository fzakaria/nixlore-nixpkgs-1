From: "yboettcher" <yboettcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Tue, 07 Jan 2025 23:51:43 +0000
Message-ID: <360893.c2576440937@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2576440937
X-GitHub-Login: yboettcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome that you got it to work :grin: When you say `telling CMake about the ROCm path`, do you refer to the CMake file of whatever project you are compiling with the adaptivecpp compiler? I did not test this yet, but I want to try it in the next few days.

As for darwin, this is where the darwin call was initially added: https://github.com/NixOS/nixpkgs/pull/236274/files#r1264687523. I also had issues with ofborg builds on darwin and apparently, that was what was necessary to make it work. Maybe using a newer sdk would help the darwin build? I don't know whether there is any other way to quickly check this without waiting for ofborg (aside from using apple hardware, which I don't have).

It does seem though that nixpkgs-vet does not like it when a package in `pkgs/by-name/...` is called with anything other than a plain callPackage. Was there a reason why you moved it there? Other than putting it back into pkgs/development and using a newer apple-sdk, I admittedly have no idea of how to make this work with darwin, so I'd personally be fine with marking this as broken if that is not an option/does not work.

Would  it be possible to use the version of the rocm package in the broken check? As in `broken = rocmSupport && lib.versionOlder rocm-runtime.version "6.3.1"`, or something like that (I just guessed rocm-runtime, I assume any rocm package following this versioning would suffice). This way, the adaptiveCppWithRocm package would start working without another update. It seems like something similar has been done for a handful of other packages, so it does not seem to be against any "rules".

As for the tests, I do like automated tests, but since the generic workflow depends on the available hardware and nixpkgs will only be able to test omp, it would not be able to detect any rocm/cuda specific failures, which does feel suboptimal. One could remove the targetsBuild input, or at least make it default to null, since — if I remember correctly — not passing ACPP_TARGETS should make it use the generic workflow (which you talk about in one of the comments), which in turn would only be able to discover the cpu and then run the omp backend. Then the test would at least show that the compiler and generic/omp workflow are working in a simple situation.
