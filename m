From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sirius: 7.6.2 -> 7.7.1
Date: Thu, 17 Apr 2025 07:13:22 +0000
Message-ID: <399209.r2774811513@nixpkgs.nixlore.dev>
In-Reply-To: <399209@nixpkgs.nixlore.dev>
References: <399209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399209#pullrequestreview-2774811513
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Breaks its main consumer CP2K with a simple type mismatch. Likely to be resolved with next CP2K release. Until then we should mark this as draft.

```
       > /build/source/tools/build_utils/fypp -n /build/source/src/metadynamics.F metadynamics.F90
┃        > /build/source/src/sirius_interface.F:469:61:
┃        >
┃        >   469 |                                                  occ_u, U_u, J_u, alpha_u, beta_u, J0_u)
┃        >       |                                                             1
┃        > Error: Rank mismatch in argument 'j' at (1) (rank-1 and scalar)
┃        > /build/source/src/sirius_interface.F:472:67:
┃        >
┃        >   472 |                                                  occ_u, u_minus_j, 0.0_dp, alpha_u, beta_u, J0_u)
┃        >       |                                                                   1
┃        > Error: Rank mismatch in argument 'j' at (1) (rank-1 and scalar)
```

cc @markuskowa
