From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.thinc: 9.1.1 -> 8.3.6, revert fixes python3Packages.spacy
Date: Wed, 07 May 2025 10:40:27 +0000
Message-ID: <404881.r2821273833@nixpkgs.nixlore.dev>
In-Reply-To: <404881@nixpkgs.nixlore.dev>
References: <404881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404881#pullrequestreview-2821273833
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Python packages do not allow packaging different versions of the same library and adding them to dependencies due to PYTHON_PATH conflicts. Please refer to [the documentation](https://nixos.org/manual/nixpkgs/stable/#contributing-guidelines) for more details.
> Only unversioned attributes (e.g. pydantic, but not pypdantic_1) can be included in dependencies, since due to PYTHONPATH limitations we can only ever support a single version for libraries without running into duplicate module name conflicts.

Regarding thinc 9, it had been blocked for about a year. (https://github.com/NixOS/nixpkgs/pull/305705) It seems this bump was accidentally included during the last bulk update. Therefore, we need to revert the update commit and ensure that the version of thinc released in nixpkgs 25.05 remains at version 8.
