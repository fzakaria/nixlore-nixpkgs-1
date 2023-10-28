From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pgadmin4: fix build. Also fix flask-security-too
Date: Sat, 28 Oct 2023 11:59:43 +0000
Message-ID: <262702.r1702777867@nixpkgs.nixlore.dev>
In-Reply-To: <262702@nixpkgs.nixlore.dev>
References: <262702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262702#pullrequestreview-1702777867
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please add the `build-system` dependencies in `pyproject.toml` to `nativeBuildInputs`.

It's surprising that the build currently works, but that is because `qrcode` propagates `setuptools` currently. That may change at any point and then this package would break.
