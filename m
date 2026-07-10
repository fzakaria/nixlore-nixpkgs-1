From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib: (re-)export all `builtins` functions
Date: Fri, 10 Jul 2026 22:17:22 +0000
Message-ID: <369215.c4939969872@nixpkgs.nixlore.dev>
In-Reply-To: <369215@nixpkgs.nixlore.dev>
References: <369215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369215#issuecomment-4939969872
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/369215#issuecomment-4841605408 from @overby-me :

> are all builtins exported now?

```console
❯ nix eval --json --impure --expr 'let lib = import ./lib; in with builtins; with lib; subtractLists (attrNames lib) (attrNames builtins)'
[
  "abort",
  "break",
  "builtins",
  "currentSystem",
  "currentTime",
  "derivation",
  "derivationStrict",
  "false",
  "fetchGit",
  "fetchMercurial",
  "fetchTarball",
  "fetchTree",
  "fetchurl",
  "findFile",
  "getEnv",
  "getFlake",
  "import",
  "isNull",
  "langVersion",
  "nixPath",
  "nixVersion",
  "null",
  "scopedImport",
  "storeDir",
  "storePath",
  "throw",
  "toPath",
  "traceVerbose",
```

No

This issue should be reopened
