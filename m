From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/encrypted-dns-server: init
Date: Wed, 04 Jun 2025 18:59:57 +0000
Message-ID: <411530.rc2127247505@nixpkgs.nixlore.dev>
In-Reply-To: <411530.patch.c5488e952915@nixpkgs.nixlore.dev>
References: <411530@nixpkgs.nixlore.dev> <411530.patch.c5488e952915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411530#discussion_r2127247505
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -424,6 +424,7 @@ in
>    ejabberd = runTest ./xmpp/ejabberd.nix;
>    elk = handleTestOn [ "x86_64-linux" ] ./elk.nix { };
>    emacs-daemon = runTest ./emacs-daemon.nix;
> +  encrypted-dns-server = runTest ./encrypted-dns-server.nix;

The test doesn't evaluate
```
       error: Module `nixos/tests/encrypted-dns-server.nix' has an unsupported attribute `defaults'. This is caused by introducing a top-level `config' or `options' attribute. Add configuration attributes immediately on the top level instead, or move all of them (namely: defaults driver driverInteractive drvPath enableOCR extraBaseModules extraDriverArgs extraPythonPackages globalTimeout hostPkgs includeTestScriptReferences interactive machine name node nodes nodesCompat out outPath outputName outputs passthru qemu rawTestDerivation result skipLint skipTypeCheck sshBackdoor system test testScript testScriptString type withoutTestScriptReferences) into the explicit `config' attribute.
```
