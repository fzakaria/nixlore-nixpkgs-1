From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tenacity: 9.1.2 -> 9.1.4
Date: Tue, 13 May 2025 20:53:16 +0000
Message-ID: <403127.r2838099019@nixpkgs.nixlore.dev>
In-Reply-To: <403127@nixpkgs.nixlore.dev>
References: <403127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403127#pullrequestreview-2838099019
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

nixpkgs-review won't finish, because `python3Packages.reflex` takes hours to build, while it need only 30s on the current master. Maybe its use of tenacity is a bit too tenacious, but in any case I guess this is worth investigating.

In that package, `python -m reflex.utils.pyi_generator` take 100% CPU forever. It is called from hatch_build.py.

A (working) shot in the dark is:
```nix
  postPatch = ''
    substituteInPlace reflex/utils/pyi_generator.py \
      --replace-fail "use_json=True", "use_json=False"
  '';
```

(reflex is not even directly using tenacity 🤷)

I'm currently trying with that, but 503 packages updated on x86_64-linux and 429 packages updated on aarch64-darwin can take a while…
