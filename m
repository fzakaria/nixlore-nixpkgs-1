From: "vringar" <vringar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Ghidra extensions
Date: Sat, 11 May 2024 15:03:40 +0000
Message-ID: <310343.rc1597461946@nixpkgs.nixlore.dev>
In-Reply-To: <310343.rc1597453216@nixpkgs.nixlore.dev>
References: <310343@nixpkgs.nixlore.dev> <310343.rc1597453216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310343#discussion_r1597461946
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/ghidraninja-ghidra-scripts/default.nix b/pkgs/tools/security/ghidra/extensions/ghidraninja-ghidra-scripts/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    # Replace subprocesses with store versions
> +    substituteInPlace binwalk.py --replace-fail 'subprocess.call(["binwalk"' 'subprocess.call(["${binwalk}/bin/binwalk"'
> +    substituteInPlace swift_demangler.py --replace-fail '"swift"' '"${swift}/bin/swift"'
> +    substituteInPlace yara.py --replace-fail 'subprocess.check_output(["yara"' 'subprocess.check_output(["${yara}/bin/yara"'
> +    substituteInPlace YaraSearch.py --replace-fail '"yara "' '"${yara}/bin/yara "'
> +  '';
> +
> +  meta = with lib; {

From what I understand, [this line](https://github.com/NixOS/nixpkgs/pull/310343/files#diff-27c8b6de51fbcd9db56d2fd155d2f57b4220b45de42917ccf8d06906474ca926R12) would make us co-maintainers. Since you don't want that, I'll make myself the only maintainer. However, I might remove all plugins not shipped by Ghidra itself, since I don't use those either.
