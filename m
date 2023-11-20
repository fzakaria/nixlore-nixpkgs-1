From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: easier build patching
Date: Mon, 20 Nov 2023 10:02:36 +0000
Message-ID: <268551.r1739396820@nixpkgs.nixlore.dev>
In-Reply-To: <268551@nixpkgs.nixlore.dev>
References: <268551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268551#pullrequestreview-1739396820
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've been patching mastodon using an overlay like this:

```nix
self: super: {
  mastodon-custom = super.mastodon.override {
    srcOverride = super.applyPatches {
      inherit (super.mastodon) src;
      inherit (super.mastodon.src) version yarnHash;
      patches = [ ... ];
    };
  };
```

This PR would make that a bit easier to do. LGTM.

Reviewed-by: 999eagle <999eagle@users.noreply.github.com>
