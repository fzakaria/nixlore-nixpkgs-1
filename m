From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv support for compiling Rust packages and crates with architecture extensions
Date: Tue, 03 Jun 2025 15:08:33 +0000
Message-ID: <412763.c2935854688@nixpkgs.nixlore.dev>
In-Reply-To: <412763@nixpkgs.nixlore.dev>
References: <412763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412763#issuecomment-2935854688
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### The GCC options 
What's important to realize about the flags for GCC is that they directly reflect the `-march` and `-mtune`arguments passed to gcc. It seems that at some point someone thought it would be nice if other options were set automatically based on the options for these flags, so there's some extra stuff that nixpkgs to extract the underlying arch from the `-march` flag and set it in relevant locations. This overloads it's function from purely setting the build flag, which has its advantages and disadvantages, but at the core the option is GCC specific and shouldn't be thought of as a generic way of specifying a microarch (at least from what I've gathered, please correct me if I'm wrong).

#### Potential Rust option
Following this lead for rust would most certainly mean that there should be an explicit option such as `platform.cpu` which sets the rust build flag, and that arch should be left alone so that it actually reflects what arch means in the rust build system. This is what I meant by correspondence, not that the options had the same name or did the same thing, but that they exists for the same underlying reason and purpose, namely to set build options of that particular build system. We _could_ take inspiration from the GCC build support and make the default for the `platform.arch` based on the `cpu` option to closer match GCC, but I think it's important that we preserve the current decision of having the options in nixpkgs directly reflect flags in the underlying build system.

#### The downsides, and why a global option makes sense
That's not to say I don't understand the other side of the argument: Forcing people to understand how each build system works and individually override them to compile packages optimized for particular architecture is silly, but the solution is definitely not to misname a bunch of options in the rust tool chain to match the GCC tool chain. I think a much better approach is to pull the option out of the individual build tools entirely, and create a top level microarch option that gets propagated to any build tools that can accept it. This also makes it easy for other build systems to gain support for this option down the line. 

#### PR Scope
In an effort to keep the changes to this PR minimal, I would like to focus on just adding the extra build flags to the rest tool chain. This should be fairly easy, and it will open the door for people to be able to compile optimized binaries, if not with a little bit more effort and understanding (which is not the end of the world given the potential downsides of doing so). It's not a bad idea to open another issue for creating a global microarch option, though, as I still think it's the best solution for nixpkgs going forward.

## TLDR
The build options `arch` and `tune` in gcc specifically reflect gcc flags, and shouldn't be a guide for naming options in rust, and certainly shouldn't be used to define the microarch for rust. The rust toolchain should have a `cpu` option which sets the `-C target-cpu=...` to reflect the rust build system, but having a global microarch setting is a good goal. To keep the scope of this PR down, lets focus on getting the rust option added, and leave the global option to another issue/PR.
