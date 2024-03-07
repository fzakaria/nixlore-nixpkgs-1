From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatic `finalAttrs` pattern migration
Date: Thu, 07 Mar 2024 15:23:46 +0000
Message-ID: <293452.c1983748259@nixpkgs.nixlore.dev>
In-Reply-To: <293452@nixpkgs.nixlore.dev>
References: <293452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293452#issuecomment-1983748259
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem of the irrelevant FOD hashes can be solved by embedding `version` or `rev` into the `name` of the FOD. The store path will change every time the version changes, forcing a re-fetch.
> 
>  We could make fetchers support `pname` and `version`, and provide something like `tagPrefix` to enable auto-construction of `rev` if not otherwise specified. The down side is that the file extension would be lost, which might break some `tryUnpack` hooks. To fix this, `nameSuffix` could optionally be specified.

I made a PR #294068 to demonstrate this solution.
