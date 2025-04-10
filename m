From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld: framework not found CoreFoundation when compiling with installed clang or gcc on apple silicon
Date: Thu, 10 Apr 2025 19:17:51 +0000
Message-ID: <306279.c2794923564@nixpkgs.nixlore.dev>
In-Reply-To: <306279@nixpkgs.nixlore.dev>
References: <306279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306279#issuecomment-2794923564
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compilers in nixpkgs aren’t really meant to be added to your home or system config. They depend on environment variables for configuration that won’t set (e.g., to find packages, or the SDK on Darwin). In the case of the Darwin SDK (as of 24.11), it depends on the `SDKROOT` environment variable.

The easiest way to make sure your environment is set up for Nix is by using a dev shell or by writing a derivation. You could set `SDKROOT` in your config to `apple-sdk.sdkroot`, but it will probably confuse Apple’s tooling if you need to use it.

> I needed clang 19 (MacOS ships with clang 16)

FWIW, Apple’s Clang versioning does not correspond to LLVM’s. They give it whatever version Xcode uses when that Clang ships. Their Clang also comes from a private fork, which corresponds roughly with that year’s LLVM releases plus some stuff that hasn’t been upstreamed yet.
