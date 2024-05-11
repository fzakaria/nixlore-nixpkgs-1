From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Ghidra extensions
Date: Sat, 11 May 2024 13:59:35 +0000
Message-ID: <310343.rc1597453216@nixpkgs.nixlore.dev>
In-Reply-To: <310343.patch.4e3898b79a5d@nixpkgs.nixlore.dev>
References: <310343@nixpkgs.nixlore.dev> <310343.patch.4e3898b79a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310343#discussion_r1597453216
X-GitHub-Login: roblabla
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

Should those have a maintainer added? I'm personally not very interested in maintaining all the plugins - I don't follow their development nor use them.
