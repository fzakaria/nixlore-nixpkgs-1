From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: auto-cpufreq
Date: Mon, 24 Mar 2025 00:43:02 +0000
Message-ID: <392278.c2746598708@nixpkgs.nixlore.dev>
In-Reply-To: <392278@nixpkgs.nixlore.dev>
References: <392278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392278#issuecomment-2746598708
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can use an overlay for now
```nix
      (final: prev: {
        # FIX: https://github.com/NixOS/nixpkgs/issues/392278
        auto-cpufreq = prev.auto-cpufreq.overrideAttrs (oldAttrs: {
          postPatch =
            oldAttrs.postPatch
            + ''

              substituteInPlace pyproject.toml \
              --replace-fail 'psutil = "^6.0.0"' 'psutil = ">=6.0.0,<8.0.0"'
            '';
        });
      })

```
