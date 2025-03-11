From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.simplekv: fix dependencies
Date: Tue, 11 Mar 2025 12:06:25 +0000
Message-ID: <388796.c2713934920@nixpkgs.nixlore.dev>
In-Reply-To: <388796@nixpkgs.nixlore.dev>
References: <388796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388796#issuecomment-2713934920
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bbenne10 Thanks for picking this up! Do you think it's worth adding `withRedis ? true` / `withMongoDb ? true` to the parameter attribute set, and using these values to conditionally append to `dependencies`?

I don't think that it is really worth it. I have made noise about this package here and on the associated issue, but the truth is that this package is either "dead" or "done" depending on your viewpoint. It isn't some cornerstone of the community and I would be surprised to find more than a dozen-ish dependents. This makes me disinclined to "rock the boat" more.

If I *were* going to move down the module parameter path, I think those values would best default to `false`, as the chances of a caller requiring both are pretty slim. Simplekv is effectively an interface and a bunch of classes that adhere to it, which means you don't need most of its dependencies for most projects.

> Could you try adding more optional dependencies to the nativeCheckInputs so more tests are run?

I could, but I know the outcome: They won't work. `boto3`, `azure-storage-blob`, and `google-cloud-storage` are not mocked in their tests and thus require access to their respective upstream services. `pymongo` requires a running mongodb and `redis` requires a running redis server. (This becomes pretty clear once you start reading the test code and seeing how it reactively skips tests when connection errors start getting thrown around. Check `tests/test_mongo.py` or `tests/test_redis.py` for easy examples. The rest rely on `pytest.importorskip` and will start failing if we add those dependencies to nativeCheckInputs.)

My initial assertion that "dulwich is not special" was actually somewhat incorrect. It is true that it is an independent backend for simplekv and should not be required at runtime if the user does not require it. However, it *is* special in that it is the only 3rd party dependent test suite that I think we can reliably run without an external service to be running.

I'll address the nits above and push. Thanks for a thorough and thoughtful review.
