From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: simplify usage of headers
Date: Mon, 07 Apr 2025 21:20:28 +0000
Message-ID: <385341.c2784654642@nixpkgs.nixlore.dev>
In-Reply-To: <385341@nixpkgs.nixlore.dev>
References: <385341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385341#issuecomment-2784654642
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I found this:
```patch
+  # don't automatically move the include directory from $headers back into $out
+  moveToDev = false;
+
```

It's also used by `nodejs` for its `nodejs.libv8` output (it also has an include dir) so I think this is the most "appropriate" solution.

The previous solution with `outputInclude` is also correct and I'm also fine with that so I'll let you decide which one you find better.
