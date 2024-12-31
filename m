From: "not-my-profile" <not-my-profile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minio: introduce rootUser and rootPasswordFile options
Date: Tue, 31 Dec 2024 10:27:05 +0000
Message-ID: <369507.c2566324115@nixpkgs.nixlore.dev>
In-Reply-To: <369507@nixpkgs.nixlore.dev>
References: <369507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369507#issuecomment-2566324115
X-GitHub-Login: not-my-profile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old configuration should still work with the exception of the minio-restart service, which I just updated to only check for the new path. We could also have two such service definitions to be fully backwards compatible.

Supporting 3 different ways of configuration for the credentials (accessKey & secretKey, rootCredentialsFile and now rootUser/rootPasswordFile) does however complicate the nix module a bit. Especially the test code if we want to exhaustively test all supported ways. Perhaps we should remove one or both of the now deprecated ways? I'm not sure what the common practice regarding option deprecation/removal is.

But yes in any case I agree that this should be noted in the release notes (either the deprecation or the removal).
