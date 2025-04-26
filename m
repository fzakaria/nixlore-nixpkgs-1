From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libstemmer: Fix build without "pic" hardening
Date: Sat, 26 Apr 2025 18:51:17 +0000
Message-ID: <401632.c2832523910@nixpkgs.nixlore.dev>
In-Reply-To: <401632@nixpkgs.nixlore.dev>
References: <401632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401632#issuecomment-2832523910
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was discovered with someone who disabled hardening on stdenv to help get cross working. With an overlay like this: https://git.outfoxxed.me/outfoxxed/jupiter-test/src/commit/6416e62afef6fa8e31b3482d905527c79d42a927/cpu.nix#L2

However, that's a lot of rebuild. Maybe something like this?

```
python3Packages.pystemmer.override {
  libstemmer = libstemmer.overrideAttrs (old: {
    hardeningDisable = [ "all" ];
  });
}
```

(note i'm not at a convenient place to test this so i haven't tried this)
