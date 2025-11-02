From: "menixator" <menixator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: documentation on aapt via `GRADLE_OPTS` is wrong/does not work
Date: Sun, 02 Nov 2025 11:23:22 +0000
Message-ID: <402297.c3477880801@nixpkgs.nixlore.dev>
In-Reply-To: <402297@nixpkgs.nixlore.dev>
References: <402297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402297#issuecomment-3477880801
X-GitHub-Login: menixator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came across this issue as well. To get around it, I had to override the gradle package itself and added the property to `/lib/gradle/gradle.properties`. 

The current gradle derivation(s) in nixpkgs unstable comes with a wrapper that for some reason does not allow you to override the actual gradle derivation that it is wrapping. I just ended up copying the entire gradle folder from nixpkgs to my flake and making the wrapper accept additional content to be added to the gradle.properties file that comes with the derivation.

I'd like to see the gradle wrapper reworked to allow more control of the gradle derivation that it is wrapping. Right now you can only override [the arguments to the derivation](https://github.com/NixOS/nixpkgs/blob/3f22659254df725d91db50d01ee8ffab38e6aece/pkgs/development/tools/build-managers/gradle/default.nix#L138-L160). But overriding the attributes with `overrideAttrs` seems to be impossible while wrapping gradle.

The [`wrapFunction`](https://github.com/NixOS/nixpkgs/blob/daf6dc47aa4b44791372d6139ab7b25269184d55/pkgs/top-level/all-packages.nix#L7430) used to be exposed for 25.05 but its no longer there in unstable now. But honestly I'd rather do `pkgs.gradle-wrapped.override { gradle = ... }` than do something like `pkgs.wrapGradle ... ` because the former is more idiomatic.
