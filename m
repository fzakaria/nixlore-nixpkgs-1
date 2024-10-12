From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser: 13.5.7 -> 14.0
Date: Sat, 12 Oct 2024 19:32:15 +0000
Message-ID: <347698.c2408672487@nixpkgs.nixlore.dev>
In-Reply-To: <347698@nixpkgs.nixlore.dev>
References: <347698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347698#issuecomment-2408672487
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While looking at the `firefox-bin` package I noticed this part:
```nix
  # Firefox uses "relrhack" to manually process relocations from a fixed offset
  patchelfFlags = [ "--no-clobber-old-sections" ];
```

And it turns out that fixes the segfault for us, too! More info about the original fix for `firefox-bin`: #257980

---

There is still a segfault in Tor itself, but I'm working on a fix and will push another update soon.
