From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkBinaryCache: fix FileHashes
Date: Mon, 23 Dec 2024 16:46:29 +0000
Message-ID: <367241.c2560014370@nixpkgs.nixlore.dev>
In-Reply-To: <367241@nixpkgs.nixlore.dev>
References: <367241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367241#issuecomment-2560014370
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron If you use this function to cache any derivations, you will see that the FileHash and NarHash in the resulting narinfos are always the same.  This cannot be correct, since the files are different.  That's happening because the old code was hashing the file tree rather than the xzipped file.  My change fixes that.

You can also compare against a cache produced by `nix copy`.  The FileHash values should match the ones produced by the new code here.
