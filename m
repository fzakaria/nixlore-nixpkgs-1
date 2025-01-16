From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: peazip
Date: Thu, 16 Jan 2025 12:08:22 +0000
Message-ID: <374281.c2595365261@nixpkgs.nixlore.dev>
In-Reply-To: <374281@nixpkgs.nixlore.dev>
References: <374281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374281#issuecomment-2595365261
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure, the build itself doesn't fail, but it is still failing and so cannot be easily installed

something like this in the config?
```
 allowInsecurePredicate = pkg: pkg ? pname && builtins.elem pkg.pname [
    "peazip"
  ];
```

> The unsecure dependency should be stripped out by upstream

https://github.com/peazip/peazip
