From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-tmpfiles: add settings option
Date: Mon, 23 Oct 2023 19:24:28 +0000
Message-ID: <262731.c1775879947@nixpkgs.nixlore.dev>
In-Reply-To: <262731@nixpkgs.nixlore.dev>
References: <262731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262731#issuecomment-1775879947
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, in this context, there's either perfect or good enough.

Perfect should probably take the form of using the convergence script to connect to some varlink API or similar to inject the merged configuration options with provenance and we can wire it up in the NixOS modules and use the mkPriority stuff.

Good enough is letting users do informal priority via the lexorder and it's sad because no introspection at Nix level but we recover provenance on the disk and it's nice for debugging.

Usually, anyway, it's already very hard to introspect the existing rules because they are all over the places in a NixOS system. Provenance seems appealing for me and this PR would improve the situation.

I understand how frustrating this can be from an conceptual perspective, but I believe that operational considerations would trump things here for me.

Of course, we can revisit later if the API is a PITA, let's not make the choice of something that locks us into something.
