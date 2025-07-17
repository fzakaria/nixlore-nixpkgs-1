From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.kdl: init
Date: Thu, 17 Jul 2025 19:39:55 +0000
Message-ID: <412029.c3085258664@nixpkgs.nixlore.dev>
In-Reply-To: <412029@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029#issuecomment-3085258664
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that as a first step, we don't need a super sophisticated merging solution *yet*. It sucks that KDL settings modules will not be "mergeable" by default. We could perhaps recommend creating a a set of minimal scaffolding options, with inspiration from modules that otherwise have their own custom freeform text shaped configs. `services.caddy` has some helpers for the toplevel structure of their configuration: it lets you define the global config, some ACME service integration, and separating the virtual hosts; but if you even want to do *any* routing you *have* to use the unshaped `extraConfig`. There's even the option to opt out entrely and just provide your own `configFile` directly.

The KDL format is really more like `extraConfig` with `types.lines` than any "settings" shaped format. We should likewise always use the `config` terminology to refer to KDL-shaped configuration options.

And then, in a *separate* pull request, we should create an abstraction for the KDL type: call it `extensible-kdl` or whatever. A useful way i would think this can work is if we have every definition define some *transformation*, so instead of just putting a node, we'd have a more specialized thing like `find-equal-and-merge-children-or-new-node` (could perhaps be called `section`), and the first definition like this would create a new node, but the second one would merge into the existing node.

Maybe the "document scope" could have a set of default merging rules for certain types of nodes, (and every list of children would also introduce a new "document scope")

However that will look, i think it's future work. It's not directly related to this PR. I'd love if we can first focus on just standardizing the *representation for a KDL document in NIx and how to serialize it*, without getting distracted with also making it luxurious to *use in many modules*.

This PR doesn't define a proper "settings format": it's just the serialization format. `formats.kdl` is one step higher and nicer to use than a raw string, but it is still the "raw" config format: we shouldn't pretend like it's supposed to be the final step in RFC 0042 compliance for KDL-configured applications.
