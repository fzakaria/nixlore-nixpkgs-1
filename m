From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beets: fix building
Date: Sun, 03 Dec 2023 16:17:12 +0000
Message-ID: <268598.c1837528817@nixpkgs.nixlore.dev>
In-Reply-To: <268598@nixpkgs.nixlore.dev>
References: <268598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268598#issuecomment-1837528817
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey all, I haven't delved into the details of this PR, but I experienced an issue related to this change which maybe could be improved. I had the following in one of my overlays:

```nix
self: super: {
  # select plugins in beets
  beets = super.beets.override {
    pluginOverrides = {
      # Many other overrides with simple `enable = false/true` that
      # didn't cause issues
      # ...
      # This one is problematic
      sonosUpdate = { enable = false; };
    };
  };
}
```

And I got the build error:

```
Disabled tests path "test/test_sonosUpdate.py" does not exist. Aborting
```

I guessed correctly that I needed instead:

```nix
      sonosUpdate = { enable = false; testPaths = []; };
```

But it wasn't trivial to figure that out... Could we perhaps improve the override API to always set `testPaths = []` in case `enable = false;`?
