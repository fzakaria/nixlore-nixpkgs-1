From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need help resolving node-gyp issue for new package (scrypted)
Date: Wed, 07 May 2025 12:27:21 +0000
Message-ID: <372605.c2858392221@nixpkgs.nixlore.dev>
In-Reply-To: <372605@nixpkgs.nixlore.dev>
References: <372605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372605#issuecomment-2858392221
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `node-pty` is supposed to have `node-addon-api` in its `dependencies`, not `devDependencies`. The official [repo by microsoft](https://github.com/microsoft/node-pty/blob/d738123f1faf7287513b0df8b9e327be54702e94/package.json#L47) has this. Their fork however, does not, even on [trunk tip](https://github.com/scryptedapp/node-pty/blob/4ab9fc694b47800d69d21b2b700ef68064512f2d/package.json#L68). I think I just got a successful build by just swapping out their in-house version for the one by MS. Submitting a PR for it soon.
