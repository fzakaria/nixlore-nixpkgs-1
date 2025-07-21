From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authelia: 4.39.4 -> 4.39.6
Date: Mon, 21 Jul 2025 20:04:34 +0000
Message-ID: <424767.c3098432303@nixpkgs.nixlore.dev>
In-Reply-To: <424767@nixpkgs.nixlore.dev>
References: <424767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424767#issuecomment-3098432303
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pnpm deps does indeed generate a different hash on darwin than on linux, even though it downloads the same deps versions and the same pnpm version is used in both cases.

Looking at the [upstream pnpm-lock.yaml file](https://github.com/authelia/authelia/blob/master/web/pnpm-lock.yaml#L1162), there are dependencies that have different versions/hashes based on the OS, but it was already the case for previous Authelia versions (which did not have this problem).

Weird :/
