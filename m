From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode.chromadb: enable check phase
Date: Wed, 18 Jun 2025 20:11:32 +0000
Message-ID: <417811.c2985560966@nixpkgs.nixlore.dev>
In-Reply-To: <417811@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811#issuecomment-2985560966
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume it is better to disable the entire [`test_chroma.py` file](https://github.com/chroma-core/chroma/blob/0.6.3/chromadb/test/test_chroma.py), rather than just the [`test_local_db` test](https://github.com/chroma-core/chroma/blob/0.6.3/chromadb/test/test_chroma.py#L54-L59), as that file is mostly all database tests that I assume have concurrency issues?

Also, I assume we want to disable on `buildPlatform.isDarwin` rather than `hostPlatform.isDarwin`? Since the concurrency issues relate to the actual builder platform not the final runtime target platform.

EDIT: implemented it as above, for now
