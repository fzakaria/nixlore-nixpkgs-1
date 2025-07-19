From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.kdl: init
Date: Sat, 19 Jul 2025 15:20:19 +0000
Message-ID: <412029.c3092406369@nixpkgs.nixlore.dev>
In-Reply-To: <412029@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029#issuecomment-3092406369
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This actually seems to not be the case (and this might be where our disagreements lie); Here's what I found on this, since the NixOS manual mentions `pkgs.formats` under [Options for Program Settings](https://nixos.org/manual/nixos/stable/#sec-settings-options):
> 
> > Nix-representable ones: These can trivially be mapped to a subset of Nix syntax. E.g. JSON is an example, since its values like {"foo":{"bar":10}} can be mapped directly to Nix: { foo = { bar = 10; }; }. Other examples are INI, YAML and TOML. The following section explains the convention for these settings.
> > Non-nix-representable ones: These can’t be trivially mapped to a subset of Nix syntax. Most generic programming languages are in this group, e.g. bash, since the statement if true; then echo hi; fi doesn’t have a trivial representation in Nix.
> 
> I think that we agree that KDL would belong in the non-nix representable category, which would therefore contradict the point of `pkgs.formats` (as the languages need to be directly serializable from a nix attrset).

KDL is Nix-representable. I did bring up nginx and Caddyfiles as examples of "perhaps they are similar to KDL" ("XML-like"), but these are more like programming languages, and have many different kinds of statements/directives. I was mistaken to bring them up as equivalents, because KDL is *way simpler* and is *just a document format*. Its data model is dead simple, and does have a trivial representation in Nix. The fact that the Nix representation does not play super nicely with the module system *is* unfortunate. But it is still definitely Nix-representable.

> The subsequent section on Nix-representable formats, mentions pkgs.formats:
> > By convention, formats like this are handled with a generic settings option, representing the full program configuration as a Nix value. The type of this option should represent the format. The most common formats have a predefined type and string generator already declared under pkgs.formats
> 
> Considering how complex kdl may be, I still think this PR is necessary, but I also think that it might not belong under `pkgs.formats`. However I am unsure about namespaces, as this still needs to be under `pkgs` (because of `jsonkdl`). Would `writers` perhaps be a better fit for this?

As said, i already believed the original intention of `pkgs.formats` was "fully mergeable settings formats". I don't think that's how it should be; i think `kdl` fits in there fine, and as said, it's *already sufficient* for most applications (this is completely okay for real-world users of niri, for instance). We can already "represent the full program configuration as a Nix value".

I also recognize that there *is* a significant difference in usability between what's already in `pkgs.formats` and our KDL format. I wouldn't be opposed to putting it in a different namespace. I do think it is unnecessary, but it makes basically zero difference to me.

> Considering how complex kdl may be,

KDL is not complex. It's got a dead simple data model that hasn't changed since v1.
