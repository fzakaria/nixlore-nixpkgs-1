From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.kdl: init
Date: Thu, 17 Jul 2025 19:52:13 +0000
Message-ID: <412029.c3085287253@nixpkgs.nixlore.dev>
In-Reply-To: <412029@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029#issuecomment-3085287253
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that as a first step, we don't need a super sophisticated merging solution _yet_. It sucks that KDL settings modules will not be "mergeable" by default. We could perhaps recommend creating a a set of minimal scaffolding options, with inspiration from modules that otherwise have their own custom freeform text shaped configs. `services.caddy` has some helpers for the toplevel structure of their configuration: it lets you define the global config, some ACME service integration, and separating the virtual hosts; but if you even want to do _any_ routing you _have_ to use the unshaped `extraConfig`. There's even the option to opt out entrely and just provide your own `configFile` directly.


That's fair. So you suggest that every module should implement their own mapping? That would make sense

> The KDL format is really more like `extraConfig` with `types.lines` than any "settings" shaped format. We should likewise always use the `config` terminology to refer to KDL-shaped configuration options.

That does make things easier. But this would mean that for now, it'd be easier to just provide a `types.lines` option and write it verbatim?

> However that will look, i think it's future work. It's not directly related to this PR. I'd love if we can first focus on just standardizing the _representation for a KDL document in NIx and how to serialize it_, without getting distracted with also making it luxurious to _use in many modules_.

Fair. I apologize for bike shedding again, I thought that this would be necessary in order to get things moving, but it'd make more sense to have it in a separate PR.

> This PR doesn't define a proper "settings format": it's just the serialization format. `formats.kdl` is one step higher and nicer to use than a raw string, but it is still the "raw" config format: we shouldn't pretend like it's supposed to be the final step in RFC 0042 compliance for KDL-configured applications.

The thing that bothers me however is that this seems to not be an issue for the other config formats; their `generate` functions are able to be used for RFC 0042 compliance just fine. Is this just a byproduct of being easier formats to map one-to-one or is that actually the point of `pkgs.formats`? This is unclear to me and I don't think I was able to find information on this.
