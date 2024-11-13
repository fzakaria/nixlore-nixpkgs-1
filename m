From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjpeg: don't use vendored libs in tests
Date: Wed, 13 Nov 2024 14:16:22 +0000
Message-ID: <355345.c2473749189@nixpkgs.nixlore.dev>
In-Reply-To: <355345@nixpkgs.nixlore.dev>
References: <355345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355345#issuecomment-2473749189
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Going to try to spend a little time to see if it’s possible to just make CTest work normally before merging this.)

I'm not super confident that the test are actually passing -- the build succeeds but I think they are just silently failing. it seems that there is a required data repo we are not downloading: https://github.com/uclouvain/openjpeg-data.

downloading the data and then adding
```
    "-DJPYLYZER_EXECUTABLE=${lib.getExe' jpylyzer "jpylyzer"}"
    "-DOPJ_DATA_ROOT=./data"
```
to the `cmakeFiles` has  `ctest` emit less errors (the data files can be located) but still 10% of the tests fail.


building a "successful" test run then looking in the `Testing` directory shows lots of errors due to not finding the test data directory and I assume that the actual result is only 35% of the tests pass -- which is what just running `ctest` in the build directory shows.
