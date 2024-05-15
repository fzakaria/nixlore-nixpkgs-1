From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ratchet: init at 0.9.2
Date: Wed, 15 May 2024 14:06:55 +0000
Message-ID: <311799.c2112650002@nixpkgs.nixlore.dev>
In-Reply-To: <311799@nixpkgs.nixlore.dev>
References: <311799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311799#issuecomment-2112650002
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the primary point of discussion in #282464 was related to excluding tests that make network requests from the checkPhase

```
        "TestResolve" # requires network access
        "TestLatestVersion" # requires network access
```

Including either or both of these fails locally and/or in CI so I reverted this in https://github.com/NixOS/nixpkgs/pull/311799/commits/7ccaef3c2bdd1ba995941c0d193be922099e5d95 , which was not included in the initial submission but experimented with for the purpose of re-executing something very close to what is in #282464 with the latest version of ratchet. As mentioned in the OP, I did experiment locally and successfully with nixos module tests in https://github.com/NixOS/nixpkgs/commit/0dc182611b02e10e01dbe097b48dbc7725495cf8, but assume these would be undesirable to include with this package. Of course they could be included with updates if a reviewer disagrees.
