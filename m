From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] WIP: python3Packages.pytestCheckXfailHook: init
Date: Sat, 11 Nov 2023 23:53:15 +0000
Message-ID: <264175.c1806946841@nixpkgs.nixlore.dev>
In-Reply-To: <264175@nixpkgs.nixlore.dev>
References: <264175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264175#issuecomment-1806946841
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does pytest-xdist break tests, even if we leave existing disabledTests in place? If this problem could be solved, it would be nice if it could be integrated into pytestCheckHook itself.

It seems `pynetdicom` fails with `pytest-xdist`, even without this new hook. /shrug
Running a test now, but it will take a while.
UPDATE: `pynetdicom` with this hook added times out with `client_loop: send disconnect: Broken pipe`.

I'd be careful extending `pytestCheckHook` to include this, due to all the false positives it may xfail. Maybe if we strip all the defaults.
