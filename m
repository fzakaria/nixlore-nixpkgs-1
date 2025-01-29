From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add concatMapAttrsToList
Date: Wed, 29 Jan 2025 11:49:02 +0000
Message-ID: <369146.r2580775092@nixpkgs.nixlore.dev>
In-Reply-To: <369146@nixpkgs.nixlore.dev>
References: <369146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369146#pullrequestreview-2580775092
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think could be a lgtm change. Feels natural to me to have this kind of transformation between attribute sets and lists.
Currently newcomers would do something like `foldlAttrs (acc: name: value: acc ++ [ ...  ]) [] attrs` but i'd expect that to be much slower since `concatMap` is a builtin and list concatenation is expensive.

Downside: we could try to find a better name.
