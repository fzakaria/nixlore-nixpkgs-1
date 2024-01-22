From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmg: Fix licensing
Date: Mon, 22 Jan 2024 18:51:17 +0000
Message-ID: <282774.c1904605615@nixpkgs.nixlore.dev>
In-Reply-To: <282774@nixpkgs.nixlore.dev>
References: <282774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282774#issuecomment-1904605615
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will adjust this to instead backport https://github.com/Rosalie241/RMG/commit/559cb6ba37f22b11ca2ca944c1db3d46faed97a5 and use the new option.

> For anyone that wants to deal with the non-free plugin I would suspect it would need to be provided in its own package?

The package code is the same, but they will have to override the regular package to enable the plugin
```
environment.systemPackages = with pkgs; [
  (rmg.override {
    # I want this plugin
    withAngrylionRdpPlus = true;
  })
];
```
use the switches in their package management setup to allow packages with unfree & problematic licenses, and build the package locally. At which point, the sin is happening only on their system.

That's good enough for addressing the concern in the short term, I'll let the maintainer decide if they wish to make this more conveniently opt-inable.
