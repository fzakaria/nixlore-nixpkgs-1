From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test-driver: add `wait_for_qmp_event`
Date: Sun, 26 Nov 2023 18:43:23 +0000
Message-ID: <262772.rc1405458345@nixpkgs.nixlore.dev>
In-Reply-To: <262772.rc1404879719@nixpkgs.nixlore.dev>
References: <262772@nixpkgs.nixlore.dev> <262772.rc1404879719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262772#discussion_r1405458345
X-GitHub-Login: roberth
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

It'd feel like using the list `filter` function in Nix.
Also
- easier to understand because the important logic isn't hidden away in the test framework
