From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotultimate: init at 2025.2.4
Date: Tue, 15 Oct 2024 05:35:12 +0000
Message-ID: <348402.c2412936958@nixpkgs.nixlore.dev>
In-Reply-To: <348402@nixpkgs.nixlore.dev>
References: <348402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348402#issuecomment-2412936958
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Though I was more interested in why one would want to perform an update to the same URL.

The motivation for `--ignore-same-version` was also updating hashes for multiple attributes (e.g. `src` and `cargoHash`): https://github.com/NixOS/nixpkgs/commit/4627e4849e6df96d1b18b14144d39256e606387e

It is not clear to me what would the use case be here. If the URL were the same then the hash would be the same and there would be nothing to update. The only scenarios I was able to come up with were pretty unlikely IMO:

- When source for some of the platforms stayed behind – though then the `version`  attribute would no longer be correct for those.
- There are multiple FODs with the same source URL but different hash e.g. because of different `postFetch`.
