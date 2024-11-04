From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portaudio: apple-sdk migration
Date: Mon, 04 Nov 2024 17:20:43 +0000
Message-ID: <353078.c2455283078@nixpkgs.nixlore.dev>
In-Reply-To: <353078@nixpkgs.nixlore.dev>
References: <353078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353078#issuecomment-2455283078
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So is it possible (as in the musescore case) to build a package using an old SDK and building the dependencies of it with the same old SDK?

To elaborate on @emilazy’s comment, the legacy SDK had problems with propagated packages, which is what Qt did. It propagated a bunch of different frameworks. In the legacy, frameworks were normal packages. If you had CoreAudio 11.0 and CoreAudio 12.3, you’d have to versions of effectively the same framework. These would get mixed, and your build would break (usually with an error related to punctuation).

The solution for the legacy SDK was to do a bunch of hackery (using `overrideSDK`) to replace those propagated frameworks with the ones for the preferred SDK. Qt (for example) would still be built with whatever SDK it used, but you would get the frameworks you needed for your package. Usually. Unfortunately, there are ways to propagate packages that are invisible from Nix (e.g., setup hooks, interpolating a package’s path in a phase script, etc).

The new SDK works by defining the SDK as a sysroot at `SDKROOT` (and a path to all the SDK bits at `DEVELOPER_DIR`). There can only ever be one sysroot at that environment variable. If you add every single SDK to your `buildInputs`, their hooks will cause `SDKROOT` to point to the SDK with the highest version (probably 15.0). Both cc-wrapper and bintools-wrapper as well as some tooling understand this variable (e.g., CMake will pick it up and do the right thing).

That’s why there’s no risk from having multiple SDKs. The hooks resolve them to one SDK always. The issue with propagation caused by Qt (and other libraries) is being avoided by advising against it for all but language implementations that require it. musecore and portaudio can use whatever SDKs that are appropriate for them even if those are different versions. The goal is for packages not to have to care about SDKs except when they need to use a non-default one.
