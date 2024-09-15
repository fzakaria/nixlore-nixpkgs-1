From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dogecoin: restore
Date: Sun, 15 Sep 2024 18:15:01 +0000
Message-ID: <341302.r2305489221@nixpkgs.nixlore.dev>
In-Reply-To: <341302@nixpkgs.nixlore.dev>
References: <341302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341302#pullrequestreview-2305489221
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This PR actually added `dogecoind`, but `dogecoin` is still marked broken by `broken = withGui`. The build failure of `dogecoin` seems to be compilation requiring at least C++17.

By adding this line, it compiles and runs for me:
`CXXFLAGS = lib.optionalString withGui "-std=c++17";`

I don't know how to test the GUI. But if it works without issue, please add the flag above and remove the `broken` flag.

---

Result of `nixpkgs-review pr 341302` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- dogecoin

  1 package built:

- dogecoind
