From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] tacentview: init at 1.0.46
Date: Fri, 13 Dec 2024 07:16:35 +0000
Message-ID: <341239.c2540736390@nixpkgs.nixlore.dev>
In-Reply-To: <341239@nixpkgs.nixlore.dev>
References: <341239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341239#issuecomment-2540736390
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on ARM with:
```
[8/33] Building CXX object UnitTests/CMakeFiles/UnitTests.dir/Src/UnitTests.cpp.o
FAILED: UnitTests/CMakeFiles/UnitTests.dir/Src/UnitTests.cpp.o
/nix/store/ay4xxbjafns12mn2ilhz4y7d3m3ziwqg-gcc-wrapper-13.3.0/bin/g++ -DCONFIG_RELEASE -DPLATFORM_LINUX -I/build/source/UnitTests/Inc -I/build/source/Modules/Foundation/Inc -I/build/source/Modules/Math/Inc -I/bu>
In file included from /build/source/UnitTests/Src/UnitTests.cpp:20:
/build/source/UnitTests/Src/UnitTests.cpp: In function 'int main(int, char**)':
/build/source/UnitTests/Src/UnitTests.cpp:149:15: error: 'Rule' is not a member of 'tUnitTest'
  149 |         tTest(Rule);
      |               ^~~~
/build/source/UnitTests/Src/UnitTests.h:48:146: note: in definition of macro 'tTest'
   48 | #define tTest(name)  { tUnitTest::rPrintf("\nTesting " #name "\n"); tUnitTest::UnitRequirementNumber = tUnitTest::UnitGoalNumber = 0; tUnitTest::name(); }
      |                                                                                                                                                  ^~~~
```
