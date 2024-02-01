From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste64: add package
Date: Thu, 01 Feb 2024 23:18:15 +0000
Message-ID: <285232.c1922460639@nixpkgs.nixlore.dev>
In-Reply-To: <285232@nixpkgs.nixlore.dev>
References: <285232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285232#issuecomment-1922460639
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, both `./results/celeste64/bin` and `./results/celeste64/lib/celeste64` contain both a binary and `.so` files. Is it supposed to be like that? Don't usually binaries go in `./bin` and shared objects in `./lib`?

I believe that's a quirk with `buildDotnetModule` as the documentation implies that [this is its intended purpose](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/dotnet.section.md#packaging-a-dotnet-application-packaging-a-dotnet-application), but I do believe after re-reading it I should be using `executables = [ ... ]`

Unsure of why you're getting that error because most of those dependencies should be accounted for in `runtimeDeps`
