From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio: 5.0.11 -> 5.1.2
Date: Wed, 20 Dec 2023 02:48:12 +0000
Message-ID: <275012.c1863768083@nixpkgs.nixlore.dev>
In-Reply-To: <275012@nixpkgs.nixlore.dev>
References: <275012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275012#issuecomment-1863768083
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's easy to lock this to a version via an overlay, in case you only have a valid license until that upgrade.
Something like 

```nix
final: prev: (prev.bitwig-studio.overrideAttrs (oa: {
  inherit version;

  src = builtins.fetchurl {
    url = "https://downloads.bitwig.com/stable/${version}/bitwig-studio-${version}.deb";
    sha256 = "sha256-YRt99LlbiGbRSryMEl9e7U9ugb6++pfuazcpFkFb/mk=";
  };
})
```

or alternatively to a nixpkgs commit that supports that version.
