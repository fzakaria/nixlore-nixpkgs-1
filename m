From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtracefs: remove unused valgrind
Date: Mon, 26 May 2025 12:41:04 +0000
Message-ID: <410769.c2909613603@nixpkgs.nixlore.dev>
In-Reply-To: <410769@nixpkgs.nixlore.dev>
References: <410769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410769#issuecomment-2909613603
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Valgrind is used the `Makefile` to run the tests. It's no longer used since we started using `meson`, which doesn't use Valgrind by default for running the tests. However, I can do the equivalent of what Makefile does with:

    meson test --wrapper=valgrind --timeout-multiplier 2

On my computer tests run without Valgrind for 0.3s and with Valgrind for 38s. Do you think it is worth running the tests under Valgrind in nixpkgs? If yes, we should move `valgrind` to `checkInputs` and override `checkPhase` to run the above command instead of `ninja test`.
