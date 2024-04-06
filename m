From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.arrow: workaround to reduce future`arrow-cpp` mismatches and fix build for `darwin`
Date: Sat, 06 Apr 2024 05:23:00 +0000
Message-ID: <294933.c2040972008@nixpkgs.nixlore.dev>
In-Reply-To: <294933@nixpkgs.nixlore.dev>
References: <294933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294933#issuecomment-2040972008
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, rPackages.arrow v15 has been released, right? Maybe we can first test for version equality. If it's a match, use pkgs.arrow-cpp, otherwise the overridden one.
> 
> But we'll always have to update the hash when arrow-cpp overtakes rPackages.arrow in nixpkgs. At least Idon't know of a mechanism to do it automatically. Ideally, arrow-cpp should update the R package too, or hold back until the R package is released on CRAN

Exellent idea to test that the R package major version at least corresponds to the libarrow (arrow-cpp) major version. This is also what is expected when building the R package.
https://github.com/apache/arrow/blob/6aa33210ecd9773f18ceb775306b79de132b6c6f/r/tools/check-versions.R#L33
