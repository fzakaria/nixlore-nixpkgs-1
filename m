From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: fix darwin to linux cross-compilation
Date: Sat, 12 Oct 2024 16:17:20 +0000
Message-ID: <348010.c2408615562@nixpkgs.nixlore.dev>
In-Reply-To: <348010@nixpkgs.nixlore.dev>
References: <348010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348010#issuecomment-2408615562
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overriding these variables using `makeFlags` does work to my surprise. 

Something like this:
```
makeFlags = [
  "prefix=\${out}"
  "uname_S=${deterministic-host-uname.uSystem}"
  "uname_M=${deterministic-host-uname.processor}"
  "uname_O=${deterministic-host-uname.operatingSystem}"
  "uname_R=${deterministic-host-uname.modDirVersion}"
]
```

Though I feel a bit uncomfortable relying on internal details of the `deterministic-uname` derivation. I'm not sure if this is actually much better. Maybe `deterministic-uname` could expose a "public API" through `passthru`? Happy to go with this approach if preferred though.

I could also compute these values myself, at the cost of adding a lot of complexity to an already large derivation.
