From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mixxx: pin to specific commit (EDIT: update to 2.5.1)
Date: Thu, 01 May 2025 13:56:15 +0000
Message-ID: <403296.c2844892335@nixpkgs.nixlore.dev>
In-Reply-To: <403296@nixpkgs.nixlore.dev>
References: <403296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403296#issuecomment-2844892335
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinning this commit means mixxx is no longer at version 2.5.0, so you should either:

- change the version field to 2.5.0-unstable-2025-04-20 (the date of the pinned commit), or
- backport just that commit as a patch in mixxx/default.nix, e.g.

```nix

patches = [
  (fetchpatch {
     name = "qmlwaveform: Fix moc in Qt 6.9.0";
     url = "https://github.com/mixxxdj/mixxx/commit/c1b9ab507ab32211e3befe44b5341df9f8c643ba.patch";
     hash = "xxxxxxxxx";
   })
];
```

There was also a mixxx version 2.5.1 released a few days ago, so it's worth checking if that tag includes the fix you need.
