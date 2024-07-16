From: "lavafroth" <lavafroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.beaker: replace nose tests with pytest
Date: Tue, 16 Jul 2024 10:27:28 +0000
Message-ID: <327530.c2230553668@nixpkgs.nixlore.dev>
In-Reply-To: <327530@nixpkgs.nixlore.dev>
References: <327530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327530#issuecomment-2230553668
X-GitHub-Login: lavafroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's right, the glob requires the other flag.

-------- Original Message --------
On 16/07/24 14:00, Emily  wrote:

> @emilazy commented on this pull request.
>
> ---------------------------------------------------------------
>
> In [pkgs/development/python-modules/beaker/default.nix](https://github.com/NixOS/nixpkgs/pull/327530#discussion_r1678980632):
>
>>    # Disable external tests because they need to connect to a live database.
> -  # Also disable a test in test_cache.py called "test_upgrade" because
> -  # it currently fails on darwin.
> -  # Please see issue https://github.com/bbangert/beaker/issues/166
> -  checkPhase = ''
> -    nosetests \
> -      -e ".*test_ext_.*" \
> -      -e "test_upgrade" \
> -      ${lib.optionalString (!stdenv.isLinux) ''-e "test_cookie_expires_different_locale"''} \
> -      -vv tests
> -  '';
> +  pytestFlagsArray = [
> +    "--ignore=tests/test_memcached.py"
> +    "--ignore-glob='tests/test_managers/test_ext_*'"
> +  ];
>
> Can we use disabledTests here? Maybe not, because of the glob?
>
> —
> Reply to this email directly, [view it on GitHub](https://github.com/NixOS/nixpkgs/pull/327530#pullrequestreview-2179573799), or [unsubscribe](https://github.com/notifications/unsubscribe-auth/AZUKSCCUKSYQXGKY6NICHTLZMTK2BAVCNFSM6AAAAABK5WAZK6VHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMZDCNZZGU3TGNZZHE).
> You are receiving this because you authored the thread.Message ID: ***@***.***>
