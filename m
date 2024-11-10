From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Sun, 10 Nov 2024 02:29:41 +0000
Message-ID: <354543.rc1835563449@nixpkgs.nixlore.dev>
In-Reply-To: <354543.rc1835514991@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev> <354543.rc1835514991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1835563449
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerd-fonts/update.js b/pkgs/data/fonts/nerd-fonts/update.js
> @@ -0,0 +1,74 @@
> [...]
> +        })();
> +
> +        return ({
> +            pname: pname,
> +            attrName: convertAttrName(pname),
> +            dirName: font.patchedName.replaceAll(/\s+/gu, ""),
> +            originalName: font.unpatchedName,
> +            declaresRFN: font.RFN,

It is the logic of Nix that each hash is corresponding to a fixed-output derivation, and thus a URL (not so strictly, though, since we use `fetchzip`). Pairing the hash and the URL together in the "manifest" ensures and emphasizes the connection.

Also, from the perspective of programming, now that we have the JSON for all the information of a release, why should we instead use a _fixed_ URL template which would have to be _repeated_ twice, in `update.js` as well as `default.nix`? It would be such a "bug surface", I think.
