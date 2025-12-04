From: "agowa" <agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: add a note about `strictDeps`
Date: Thu, 04 Dec 2025 16:47:08 +0000
Message-ID: <354949.c3613189172@nixpkgs.nixlore.dev>
In-Reply-To: <354949@nixpkgs.nixlore.dev>
References: <354949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354949#issuecomment-3613189172
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very much needed but I think the explanation does not go far enough. Esp. to people currently new to Nix and trying to understand this option as part of their journey will not fully understand why the mentioned things shouldn't be working. (With the current explanation I'm almost as confused about the what and why as I was before. Except that now I at least know that it is somehow related to nativeBuildInputs, buildInputs, and cross-compiling.)

I think there is some kind of design philosophy trying to be communicated here but I do not yet understand what it is. An example or two (and/or a link to where this concept is being elaborated) probably would be quite handy here.

  [spoiler] (Going to append the list of questions I wrote onto my notebook to look into just now. Maybe it helps improving the currently suggested docs by understanding what is still unclear to me as someone still kinda new to NixOS after reading the suggestion in this PR.)
Example scenario: You've a small hello-world program that needs a library foo from a hypothetical nixpkg named libfoo.
1) If libfoo is only needed to build the application, but it is never accessed at runtime (e.g. a header file to get some structs for compatibility).
2) If libfoo is required both at build and runtime.
3) If libfoo is only needed at runtime, but not at compile time (e.g. it is being dlopen-ed).

What is the result to the above scenarios...:
a) ... when `strictDeps = true` and libfoo is only included in nativeBuildInputs?
b) ... when `strictDeps = true` and libfoo is included in nativeBuildInputs AND buildInputs?
c)  ... when `strictDeps = true` and libfoo is only included in buildInputs?
d-f) Same as a-c, but each with `strictDeps = false`.
g) Implications when cross-compiling e.g. for ARM64 on a x86_64 system? (aka. does a incorrect architecture file from the build system land in the package for the target system?!?)

Edit: Potentially also useful links to add to this:
* https://ryantm.github.io/nixpkgs/stdenv/stdenv/#:~:text=By%20default%2C%20the%20run%2Dtime,even%20in%20the%20native%20case.
* https://discourse.nixos.org/t/use-buildinputs-or-nativebuildinputs-for-nix-shell/8464/2
