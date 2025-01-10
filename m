From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql with pythonSupport = true
Date: Fri, 10 Jan 2025 09:15:27 +0000
Message-ID: <372333.c2582139791@nixpkgs.nixlore.dev>
In-Reply-To: <372333@nixpkgs.nixlore.dev>
References: <372333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372333#issuecomment-2582139791
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a `PYTHON` environment variable to set the path of the interpreter:

https://www.postgresql.org/docs/current/install-make.html#CONFIGURE-ENVVARS-PYTHON

Further PostgreSQL should be wrapped to also set `PYTHONPATH`, or else modules don’t work. I wrapped it in the past in an override, but currently I am supplying it as an `ENV` variable via systemd due changes in the derivation, which is not the best solution.

I will try to make some free time to test this out in the following days.
