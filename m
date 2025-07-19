From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.kdl: init
Date: Sat, 19 Jul 2025 01:44:59 +0000
Message-ID: <412029.c3091367448@nixpkgs.nixlore.dev>
In-Reply-To: <412029@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029#issuecomment-3091367448
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I _assume_ that the point of `pkgs.formats` _was_ originally to define serialization primitives for Nix representations of data formats, which could be used to represent a mergeable configuration in its entirety, without needing to map stuff to Nix. It's also in `pkgs` because the generation functions can depend on the rest of nixpkgs (e.g. our generation depends on the `jsonkdl` package (to encode KDL-in-JSON and then convert that to actual-KDL). However, i don't _think_ that's what it _ought to represent_: it should just be serialization of those formats. The fact that JSON-like formats also represent a fully mergeable _configuration_ as-is, makes everyone's lives a lot easier. But that is _really just a coincidence_ of those formats being _genuinely easier to deal with_. It shouldn't be the requirement that every format in `pkgs.formats` is equally easy to merge with overrides.

This actually seems to not be the case (and this might be where our disagreements lie); Here's what I found on this, since the NixOS manual mentions `pkgs.formats` under [Options for Program Settings](https://nixos.org/manual/nixos/stable/#sec-settings-options): 
> Nix-representable ones: These can trivially be mapped to a subset of Nix syntax. E.g. JSON is an example, since its values like {"foo":{"bar":10}} can be mapped directly to Nix: { foo = { bar = 10; }; }. Other examples are INI, YAML and TOML. The following section explains the convention for these settings.
> Non-nix-representable ones: These can’t be trivially mapped to a subset of Nix syntax. Most generic programming languages are in this group, e.g. bash, since the statement if true; then echo hi; fi doesn’t have a trivial representation in Nix.

The subsequent section on Nix-representable formats, mentions `pkgs.formats`: 

> By convention, formats like this are handled with a generic settings option, representing the full program configuration as a Nix value. The type of this option should represent the format. The most common formats have a predefined type and string generator already declared under pkgs.formats

From what we've seen on this PR, I think that we  agree that KDL would belong in the non-nix representable category, which would therefore contradict the point of `pkgs.formats` (as the languages need to be directly serializable from a nix attrset).

Considering how complex kdl may be, I still think this PR is necessary, but I also think that it might not belong under `pkgs.formats`. However I am unsure about namespaces, as this still needs to be under `pkgs` (because of `jsonkdl`). Would `writers` perhaps be a better fit for this?
