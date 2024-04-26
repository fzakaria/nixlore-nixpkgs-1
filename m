From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMavenPackage: use nativeBuildInputs in .fetchedMavenDeps as well
Date: Fri, 26 Apr 2024 09:05:38 +0000
Message-ID: <304497.r2024513039@nixpkgs.nixlore.dev>
In-Reply-To: <304497@nixpkgs.nixlore.dev>
References: <304497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304497#pullrequestreview-2024513039
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Since this is a FOD, any added complexity/variance in the FOD increases the risk of accidentally changing the behavior (and thus the resulting hash) without noticing it (as you still had the already-built 'old' hash in your cache). For that reason I would prefer introducing a new parameter to pass additional dependencies to the deps' `nativeBuildInputs`.

This change still LGTM, feel free to merge as-is or apply this suggestion.

Reviewed-by: raboof <raboof@users.noreply.github.com>
