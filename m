From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: autosubsync
Date: Sun, 22 Jun 2025 13:02:49 +0000
Message-ID: <418949.c2994203910@nixpkgs.nixlore.dev>
In-Reply-To: <418949@nixpkgs.nixlore.dev>
References: <418949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418949#issuecomment-2994203910
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The above PR is under review. To use ffsubsync from the unstable channel in the meantime, apply this workaround:

```nix
environment.systemPackages = with pkgs; [
  (ffsubsync.overridePythonAttrs (oldAttrs: {
    dependencies = builtins.filter (dep: dep.pname or "" != "future") oldAttrs.dependencies;
  }))
];
```
