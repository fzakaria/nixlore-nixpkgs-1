From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test-driver: add `wait_for_qmp_event`
Date: Sat, 25 Nov 2023 13:05:55 +0000
Message-ID: <262772.rc1404879719@nixpkgs.nixlore.dev>
In-Reply-To: <262772.patch.1196ae6e6bdc@nixpkgs.nixlore.dev>
References: <262772@nixpkgs.nixlore.dev> <262772.patch.1196ae6e6bdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262772#discussion_r1404879719
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -740,6 +740,74 @@ def wait_for_shutdown(self) -> None:
> [...]
> +        """
> +        Wait for a QMP event that is modelled after the passed (or not) `event_model_filter`
> +        For example, if you are waiting for { 'event': 'SHUTDOWN', 'data': { 'reason': 'guest-reset' } }
> +
> +        You can pass that exact dictionary and it will return your the actual event, which may contain more data.
> +
> +        It will skip all events received in the meantime, if you want to keep them,
> +        you have to do the bookkeeping yourself and store them somewhere.

There is a lot of semantics in this function that thins down the different possible use cases for this function, while at the same time a function that simply consumes a predicate function would have multiple advantages:

- less (event-specific) code in the machine class
- more freedom for the calling user
- generally more possibilities regarding future use cases.
