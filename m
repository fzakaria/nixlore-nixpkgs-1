From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_anki_25.02.5_=E2=86=92_25.07?=
Date: Fri, 11 Jul 2025 07:56:53 +0000
Message-ID: <422471.c3061109043@nixpkgs.nixlore.dev>
In-Reply-To: <422471@nixpkgs.nixlore.dev>
References: <422471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422471#issuecomment-3061109043
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  (Caused by: failed to lookup address information: Temporary failure in name resolution)

For that, I suspect we'll end up having to use a FOD for the uv cache.

I'm not sure how platform independent the cache is, so not sure if we'll need to have a different hash per platform.

Something like: https://github.com/euank/nixpkgs/blob/7930c5a46ed24c3c847916d593342dfdf50c2244/pkgs/games/anki/default.nix#L112-L139

I'll have to check that other platforms get the same hash before we can use that (and I'm also wary that uv version updates could break the FOD, so I'll also have to a little more reading there).

Currently, the above actually gets me a working updated anki binary, so if doing a FoD of `uv sync` 's output is okay, I should have a PR pretty soon!
