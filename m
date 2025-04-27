From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencpn: remove unused pcre dependencies
Date: Sun, 27 Apr 2025 14:02:20 +0000
Message-ID: <402245.r2797649643@nixpkgs.nixlore.dev>
In-Reply-To: <402245@nixpkgs.nixlore.dev>
References: <402245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402245#pullrequestreview-2797649643
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

My dep scanner also claims no references to pcre.

Various other dependencies are being flagged (e.g. git, which is only used by cmake to fill some version info - which wouldn't work anyways as we discard the `.git` directory). Or, `libmpg123` which [should be conditional on darwin](https://github.com/OpenCPN/OpenCPN/blob/1cdd2b04d988aadfec48eaeafbb986ed8358964c/CMakeLists.txt#L2354-L2365). But cleaning that stuff up is probably better done in a seperate PR.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
