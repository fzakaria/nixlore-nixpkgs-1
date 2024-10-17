From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simpleini: init at 4.22
Date: Thu, 17 Oct 2024 23:47:28 +0000
Message-ID: <348304.c2420877884@nixpkgs.nixlore.dev>
In-Reply-To: <348304@nixpkgs.nixlore.dev>
References: <348304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348304#issuecomment-2420877884
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure, may I ask why is name necessary in src?

`fetchFromGitHub` sets `src.name = "source";`. When running `nix-build` the log will look like

```txt
these 2 derivations will be built:
  /nix/store/jid6rh7s5vgzj0namdlmyigif053w7xf-source-4.22.drv
  /nix/store/kgdsdmh6z6vlk1fm357lf1ix8gbhdawq-simpleini-4.22.drv
```

If we set `src.name = "some-useful-string";`:

```txt
these 2 derivations will be built:
  /nix/store/jid6rh7s5vgzj0namdlmyigif053w7xf-some-useful-string-4.22.drv
  /nix/store/kgdsdmh6z6vlk1fm357lf1ix8gbhdawq-simpleini-4.22.drv
```

This is useful because it helps to locate the sources when reading the logs.
Especially when fetching many sources at once - e. g. patches, extra files from another repository etc. 

> Should I add you as a maintainer too?

Yes, please.
