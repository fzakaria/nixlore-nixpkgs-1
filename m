From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: Stackage LTS 22 -> 23; ghc: 9.6.6 -> 9.8.4
Date: Sun, 19 Jan 2025 18:36:19 +0000
Message-ID: <371032.c2600974198@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032#issuecomment-2600974198
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

postgrest currently needs hasql < 1.7 (which implies a few other dependencies of that ecosystem with older version as well).

Upstream is blocked from updating, because hasql 1.7 needs transformers >= 0.6, which implies GHC 9.6. But since we rely on pkgsStatic for our releases we are blocked by #275304.

Since hasql is at 1.8 in Stackage LTS 23 - does that mean we can only mark postgrest as broken? Any other options?
