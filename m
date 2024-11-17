From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Sun, 17 Nov 2024 19:21:09 +0000
Message-ID: <353651.c2481437814@nixpkgs.nixlore.dev>
In-Reply-To: <353651@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#issuecomment-2481437814
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe a release note should be added as well? Other than that it looks good to undraft?

I'm still trying to get the nixosTests to pass, currently getting:
```
conduwuit # [   14.639198] nginx[842]: 2024/11/17 19:18:45 [error] 842#842: *2 connect() failed (111: Connection refused) while connecting to upstream, client: 2001:db8:1::1, server: conduwuit, request: "POST /_matrix/client/v3/register HTTP/1.1", upstream: "http://[::1]:6167/_matrix/client/v3/register", host: "conduwuit"
client # Error validating response: 'user_id' is a required property
```
Edit: The "connection refused" simply came from the tests running before conduwuit was listening. Still getting this error though:
```
client # Error validating response: 'flows' is a required property
client # Error validating response: 'user_id' is a required property
client # Traceback (most recent call last):
client #   File "/run/current-system/sw/bin/do_test", line 51, in <module>
client #     asyncio.get_event_loop().run_until_complete(main())
client #   File "/nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/python3.12/asyncio/base_events.py", line 687, in run_until_complete
client #     return future.result()
client #            ^^^^^^^^^^^^^^^
client #   File "/run/current-system/sw/bin/do_test", line 22, in main
client #     response = await client.room_create(federate=False)
client #                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
client #   File "/nix/store/gaqh8hck8134gf95ikccqbx4zmp313p9-python3-3.12.7-env/lib/python3.12/site-packages/nio/client/base_client.py", line 115, in wrapper
client #     self._assert_logged_in()
client #   File "/nix/store/gaqh8hck8134gf95ikccqbx4zmp313p9-python3-3.12.7-env/lib/python3.12/site-packages/nio/client/base_client.py", line 357, in _assert_logged_in
client #     raise LocalProtocolError("Not logged in.")
client # nio.exceptions.LocalProtocolError: Not logged in.
```
