From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsStatic.dnsperf`
Date: Thu, 09 Jan 2025 12:03:52 +0000
Message-ID: <370498.c2579989789@nixpkgs.nixlore.dev>
In-Reply-To: <370498@nixpkgs.nixlore.dev>
References: <370498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370498#issuecomment-2579989789
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Azathothas if you need an overlay to get this working:

```nix
# configuration.nix
nixpkgs.overlays = [
  # dnsperf doesn't have support for musl
  # remove when https://nixpk.gs/pr-tracker.html?pr=370881 is merged
  (final: prev: {
    dnsperf = prev.dnsperf.overrideAttrs {
      patches = lib.optional prev.stdenv.hostPlatform.isMusl [
        (prev.fetchpatch {
          url = "https://gitlab.alpinelinux.org/alpine/aports/-/raw/5bd92b8f86a0bf15dddf8fa180adf14344d6cc15/testing/dnsperf/musl-perf_strerror_r.patch";
          hash = "sha256-yTJHXkti/xSklmVfAV45lEsOiHy7oL1phImNTNtcPkM=";
        })
      ];
    };
  })
];
```
