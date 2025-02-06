From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetch-cargo-vendor-util.py` doesn't use proxies
Date: Thu, 06 Feb 2025 13:28:01 +0000
Message-ID: <379829.c2639831723@nixpkgs.nixlore.dev>
In-Reply-To: <379829@nixpkgs.nixlore.dev>
References: <379829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379829#issuecomment-2639831723
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try adding this the the attrset passed to buildRustPackage to see if it works? 
```nix
depsExtraArgs = {
  impureEnvVars = lib.fetchers.proxyImpureEnvVars;
};
```

Hopefully `requests` respects those variables.
If yes, let's make this the new default.
