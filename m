From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: immich-machine-learning-1.118.2
Date: Sun, 16 Feb 2025 15:19:34 +0000
Message-ID: <352113.c2661478522@nixpkgs.nixlore.dev>
In-Reply-To: <352113@nixpkgs.nixlore.dev>
References: <352113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352113#issuecomment-2661478522
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  # https://github.com/NixOS/nixpkgs/issues/352113
  immich-machine-learning = prev.immich-machine-learning.overrideAttrs (old: {
    disabledTests = (old.disabledTests or [ ]) ++ [
      # This tries to setup a GPU context
      "test_sets_default_sess_options"
    ];
  });
```

Seems to work. I'll submit a PR once I get everything tested

Edit: it compiles and runs fine, but is not actually using cuda. I'll keep looking in to it
