From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: remove `multiArch=false` and wrong usage of `extraPkgs`
Date: Wed, 24 Apr 2024 12:36:21 +0000
Message-ID: <279260.c2074847743@nixpkgs.nixlore.dev>
In-Reply-To: <279260@nixpkgs.nixlore.dev>
References: <279260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279260#issuecomment-2074847743
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I found the cause.
Before, some packages were listed twice:
- In `multiPkgs` (because they were there by default)
- In `extraPkgs` (because of `extraPkgs = pkgs: (appimageTools.defaultFhsEnvArgs.multiPkgs pkgs)`)

By removing the latter, these packages are listed only once.

Example with Zettlr (I took the pkgs from the derivations and prettified the JSON).
- After PR: 
[h3py958xa6rmhv10q9xizlx5y5qlhpqf-zettlr-3.0.2-usr-target.drv.json](https://github.com/NixOS/nixpkgs/files/15094124/h3py958xa6rmhv10q9xizlx5y5qlhpqf-zettlr-3.0.2-usr-target.drv.json)
- Before PR: 
[xjl0fnnwy3ad1czrnk6slci2kf4brp7n-zettlr-3.0.2-usr-target.drv.json](https://github.com/NixOS/nixpkgs/files/15094152/xjl0fnnwy3ad1czrnk6slci2kf4brp7n-zettlr-3.0.2-usr-target.drv.json)

By using a text comparison tool (or a [duplicate counter](https://www.somacon.com/p568.php)), you can see that "After PR" only removes duplicates.

I only tested Zettlr, but I suppose it's the same for the others.
