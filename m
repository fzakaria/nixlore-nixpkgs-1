From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/ec2-metadata-fetcher: decompress EC2 user data if compressed
Date: Sat, 27 Apr 2024 14:03:26 +0000
Message-ID: <290346.r2026654471@nixpkgs.nixlore.dev>
In-Reply-To: <290346@nixpkgs.nixlore.dev>
References: <290346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290346#pullrequestreview-2026654471
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice fix, well explained in https://github.com/NixOS/nixpkgs/issues/290336

A few thoughts:
* Is amazon-init the only consumer of `user-data`? If not, is there risk that existing users rely on passing compressed payloads via user-data, and won't be expecting it to arrive uncompressed?
* Could you squash the tidy up commit https://github.com/NixOS/nixpkgs/pull/290346/commits/e5d28bd7595de0d37578417880e6e711253c3c82 please?
