From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Runtime failure: hyper
Date: Wed, 21 Aug 2024 22:12:29 +0000
Message-ID: <261209.c2303096669@nixpkgs.nixlore.dev>
In-Reply-To: <261209@nixpkgs.nixlore.dev>
References: <261209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261209#issuecomment-2303096669
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the error log, it looks like it is missing `node-pty`. However, this should have been fetched by `npm`/`yarn`/`pnpm` but is not found in their [package.json](https://github.com/vercel/hyper/blob/canary/package.json). So this may be an issue on their part. However, it should be easy to package node-pty separately and include it as a part of `nativeBuildInputs`.
