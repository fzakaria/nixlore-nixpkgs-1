From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdragon-docker: init at 12.0.4
Date: Sun, 02 Mar 2025 06:55:12 +0000
Message-ID: <386309.c2692589976@nixpkgs.nixlore.dev>
In-Reply-To: <386309@nixpkgs.nixlore.dev>
References: <386309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386309#issuecomment-2692589976
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll give it a try. Is writing an automated test necessary?

not really, if you wish to do it, we can add it to the derivation. it's not required.

Automated tests are usually for nixos modules, not packages. Usually packages come with upstream unittests, etc. which run at checkPhase.

But we can add `passthru.tests` to the package derivation, utilising runTest or nixosTests (see https://nixos.org/manual/nixpkgs/unstable/#chap-testers), and they run for every update.
