From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule buildInputs depend on dotnet runtime packages for every possible platform
Date: Thu, 19 Sep 2024 16:32:30 +0000
Message-ID: <337030.c2361505459@nixpkgs.nixlore.dev>
In-Reply-To: <337030@nixpkgs.nixlore.dev>
References: <337030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337030#issuecomment-2361505459
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I thought about current state of affairs and have several observations:

1. During first-time creation or update of deps.nix file we don't need any of `dotnet-sdk.packages`
2. Inside of deps.nix after it's been created, we will have all really required runtime packages with a fixed version, and that might be what people actually want for some usecases.
3. But for a generic dotnet package inside nixpkgs current behavior of simplified mass-update of all packages is convenient.

What we can do with all those points above?

1. We can add an argument to a buildDotnetModule - e.g. useSharedSdkPackages with options:
    1. UseDepsOnly - which means that package strictly uses it's deps.nix .
    2. OverrideDeps - which means that we find inside deps.nix all packages that are present in `dotnet-sdk.packages` and set minor.patch version to match what's inside  `dotnet-sdk.packages`.
    3. AddAll - which means that all of the `dotnet-sdk.packages` will be appended (current behavior)
 2. In order to simplify an implementation of option 1.2, we should change a format of deps.nix file and make it a plain list of attrsets instead of a function with what is essentially a manually unrolled map over a list of attrsets. With a list of attrsets we can use a simple groupBy pname to make a lookup dictionary.
 3. We should set this new option to OverrideDeps by default. For fetch-deps we will always use UseDepsOnly mode .

What do you think?
