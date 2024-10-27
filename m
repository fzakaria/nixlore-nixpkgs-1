From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: set up sandboxing
Date: Sun, 27 Oct 2024 17:04:27 +0000
Message-ID: <344925.c2440100852@nixpkgs.nixlore.dev>
In-Reply-To: <344925@nixpkgs.nixlore.dev>
References: <344925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344925#issuecomment-2440100852
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so from what I've seen so far, there's no extension packaged in nixpkgs that requires additional changes to the hardening, at least no maintainer gave feedback.

I'm still wondering if we need some kind of `passthru.sandboxAdjustments`, however, I'm not sure how: on the same level are also settings that shouldn't be overridden by an extension (e.g. ExecStart).
Also, which priority do we give things in `sandboxAdjustments` and the module? Like, otherwise we'd need extensive `mkForce` usage in the extensions (though that's probably the most reasonable thing).

However this makes it pretty hard to catch incompatibilities between extensions with different adjustments. If everything is written down in conditionals in the module, I'd expect it to be way easier to catch issues.

And if people package things out of nixpkgs, I think it's perfectly fine to expect them to override the relevant settings on their own. Hardening the service even more is a breaking change and shouldn't be backported then, however.

---

So tl;dr I'm leaning towards leaving the change code wise as-is and writing docs (release-notes and probably even a note in the manual).

WDYT @mweinelt @wolfgangwalther @h7x4 ?
