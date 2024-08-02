From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk_12_3: init at 12.3
Date: Fri, 02 Aug 2024 04:32:31 +0000
Message-ID: <326406.c2264527946@nixpkgs.nixlore.dev>
In-Reply-To: <326406@nixpkgs.nixlore.dev>
References: <326406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326406#issuecomment-2264527946
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`overrideSDK` needs to be used to override the SDK version in the stdenv. It will replace all dependencies with the correct versions. Otherwise, Python will use a clang with an incompatible libSystem, which is causes the failures you’re seeing with IOKit. In your derivation, you can set the result to `if stdenv.isDarwin then overrideSDK stdenv "12.3" else stdenv;`.

See https://discourse.nixos.org/t/darwin-updates-news/42249/14 for more on using `overrideSDK` with the 12.3 SDK.
