From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.chromadb: fixes
Date: Sat, 07 Jun 2025 00:47:46 +0000
Message-ID: <412528.c2951328392@nixpkgs.nixlore.dev>
In-Reply-To: <412528@nixpkgs.nixlore.dev>
References: <412528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412528#issuecomment-2951328392
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vectorcode` error is due to a build failure of `python3Packahes.mcp` 1.9.1:
```sh
       > >           raise RuntimeError(
       >                 f"Comprehensive StreamableHTTP server failed to start after "
       >                 f"{max_attempts} attempts"
       >             )
       > E           RuntimeError: Comprehensive StreamableHTTP server failed to start after 20 attempts
       >
       > tests/server/fastmcp/test_integration.py:581: RuntimeError
       > ---------------------------- Captured stdout setup -----------------------------
       > Starting comprehensive StreamableHTTP server process
       > Waiting for comprehensive StreamableHTTP server to start
       > =========================== short test summary info ============================
       > ERROR tests/server/fastmcp/test_integration.py::test_fastmcp_all_features_streamable_http - RuntimeError: Comprehensive StreamableHTTP server failed to start after 20 ...
```

I see you fixed this in #414458
