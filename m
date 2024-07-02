From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lianad: init at 6.0
Date: Tue, 02 Jul 2024 14:12:56 +0000
Message-ID: <323696.r2153975568@nixpkgs.nixlore.dev>
In-Reply-To: <323696@nixpkgs.nixlore.dev>
References: <323696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323696#pullrequestreview-2153975568
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it looks a bit weird because you are effectively making two derivation (which are different except for version and source.) into one. This may not be a good idea.

Good idea:

1. Use callPackages to declare multiple packages.
2. Just build them separately, and add a comment to remind keeping version the same
3. Same to 2 but add assert to keep version the same. This may break r-ryantm, however
