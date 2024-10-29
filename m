From: "8aed" <8aed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module system `types.attrTag` shadows `name` argument for inner submodules
Date: Tue, 29 Oct 2024 11:11:03 +0000
Message-ID: <351888.c2443920419@nixpkgs.nixlore.dev>
In-Reply-To: <351888@nixpkgs.nixlore.dev>
References: <351888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351888#issuecomment-2443920419
X-GitHub-Login: 8aed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I tried that can fix this is making `submoduleWith` receive an index to read `loc` (in `merge`), rather than just taking `last loc`, and specializing `submodule` in `taggedSubmodule` to make it skip the tag name.  There is also the possibility of specializing attrTag (`attrTagWithSubmodules`).

If one of these solutions is acceptable, I'd be happy to send a PR, but wanted to discuss it here first.
