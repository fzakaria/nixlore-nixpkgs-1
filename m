From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars: init
Date: Tue, 06 Aug 2024 20:10:34 +0000
Message-ID: <301350.r2222144584@nixpkgs.nixlore.dev>
In-Reply-To: <301350@nixpkgs.nixlore.dev>
References: <301350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350#pullrequestreview-2222144584
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still not a big fan of the automatic `@`s, also noting that the name is very generic, admittedly due to my own suggestion.
Should it be like this?
```nix
replaceInPath { variables = { inherit bash; }; } ./foo.sh
```

That way it can be extended with arguments like
```nix
replaceInPath { replacements = { "/store/dir" = builtins.storeDir; }; } bar
```
