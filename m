From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidyPackages.mopidy-ytmusic: relax client libraries versions
Date: Sat, 23 Dec 2023 16:09:38 +0000
Message-ID: <273613.c1868322769@nixpkgs.nixlore.dev>
In-Reply-To: <273613@nixpkgs.nixlore.dev>
References: <273613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273613#issuecomment-1868322769
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel there's a reason that mopidy-ytmusic has [specified a dependency](https://github.com/OzymandiasTheGreat/mopidy-ytmusic/blob/fc0a029919e662474e8dcbe188280abb954f4a91/requirements.txt#L46) on an older version of ytmusicapi, and so upgrading the dependency to a new major version is not expected to work correctly. Can't the python library be configured to install the specified version instead of the latest version?

This is a bad idea for Python modules because the `PYTHONPATH` is shared between all packages in the Python instance. This may result in conflicts if you import two different `ytmusicapi` in the same Python environment.

Python applications instead can do this because we know all dependencies at build time. But this is not the case here.
