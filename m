From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 13.0.10 -> 14.0.5
Date: Tue, 01 Jul 2025 06:47:51 +0000
Message-ID: <421369.c3022109118@nixpkgs.nixlore.dev>
In-Reply-To: <421369@nixpkgs.nixlore.dev>
References: <421369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421369#issuecomment-3022109118
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Examining the error for aarch64-darwin, it appears that prefetch-npm-deps failed due to a network error.

```
...
super-productivity-deps> Error: couldn't fetch node_modules/@babel/helper-validator-option at https://registry.npmjs.org/@babel/helper-validator-option/-/helper-validator-option-7.27.1.tgz: Server error: 500 Internal Server Error
...
```

Which is caused by this line.

https://github.com/NixOS/nixpkgs/blob/d8c7a3582bc98edc4c0d29107134c93681835a0d/pkgs/by-name/su/super-productivity/package.nix#L46-L48

I guess just skipping any error was not a good idea. I will see if I can predetermine if there are any installable dependencies in a package-lock.json file.
