From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: fix shell completions when cross compiling
Date: Thu, 30 Nov 2023 22:11:15 +0000
Message-ID: <271072.rc1411327195@nixpkgs.nixlore.dev>
In-Reply-To: <271072.rc1410595935@nixpkgs.nixlore.dev>
References: <271072@nixpkgs.nixlore.dev> <271072.rc1410595935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271072#discussion_r1411327195
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ripgrep/default.nix b/pkgs/tools/text/ripgrep/default.nix
> @@ -31,23 +34,23 @@ rustPlatform.buildRustPackage rec {
>    buildFeatures = lib.optional withPCRE2 "pcre2";
>  
>    preFixup = lib.optionalString enableManpages ''
> -    ${stdenv.hostPlatform.emulator buildPackages} $out/bin/rg --generate man > rg.1
> +    ${rg} --generate man > rg.1
>      installManPage rg.1
> -  '' + ''
> +  '' + lib.optionalString enableShellCompletions ''

I see the following cases here:

* non-cross (i.e. no emulator used): same as before
* cross, but no emulator available: no reason to request man-pages, the build will fail hard.
* cross, but an emulator available:
  * everything works fine as expected -> no reason to not include man-pages[1]
  * something breaks for whatever reason: that would be a packaging bug IMHO. Also, to unbreak things, one can still override the fixup hook and disable the install-check. I don't really think this is that worse than using the enable* options you've added here because in both cases you'd need to read the source code to find out what to do exactly (i.e. these options appear in no manual and are thus almost not discoverable - a common issue).

Can you think of something else where this option might come in handy?

[1] except maybe to save closure size, but that should be solved by multipled outputs and seems out of scope in this PR. Also, nobody seems to bother in the non-cross case.
