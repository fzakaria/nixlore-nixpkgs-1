From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: init at 0.0.1-alpha.5
Date: Sat, 17 May 2025 14:05:22 +0000
Message-ID: <405281.r2848290449@nixpkgs.nixlore.dev>
In-Reply-To: <405281@nixpkgs.nixlore.dev>
References: <405281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405281#pullrequestreview-2848290449
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Python package does not appear to be useful at this point. It does not expose any functionality and all its `__main__.py` does is call the `ty` CLI.
From my understanding, it only exists in upstream to be able to deploy `ty` to pypi (by wrapping it in a Python package).
To avoid unnecessary build overhead from the package's maturin hook, I'd drop the python package from this PR entirely and only keep the Rust package.
