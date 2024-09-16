From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Mon, 16 Sep 2024 23:05:33 +0000
Message-ID: <338264.c2354180934@nixpkgs.nixlore.dev>
In-Reply-To: <338264@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#issuecomment-2354180934
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to figure out the platform discrepancy, and unfortunately, it's probably too cumbersome to handle by plucking it out. However, I decided to see how much simpler the deps would be if we vendored just for the single bazel build target we care about, and the results were quite significant (~900MB vs ~16GB). At that reduced size, I don't feel so bad having a per-platform set of deps, even if it's for a handful of changes.
