From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freemind: adopt, refactor and make deterministic
Date: Sun, 21 Apr 2024 18:59:09 +0000
Message-ID: <298977.rc1573886108@nixpkgs.nixlore.dev>
In-Reply-To: <298977.patch.d374996cac2a@nixpkgs.nixlore.dev>
References: <298977@nixpkgs.nixlore.dev> <298977.patch.d374996cac2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298977#discussion_r1573886108
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/freemind/default.nix b/pkgs/applications/misc/freemind/default.nix
> @@ -1,43 +1,74 @@
> [...]
> -    chmod +x check_for_duplicate_resources.sh
> -    sed 's,/bin/bash,${stdenv.shell},' -i check_for_duplicate_resources.sh
> +  postPatch = ''
> +    # disable the <buildnumer> task because it would edit version.properties
> +    # and add a "last edited" header to it, which is non-deterministic
> +    sed -i  '/<buildnumber/d' build.xml
> +    # replace dependency on `which`
> +    sed -i 's/which/type -p/' freemind.sh

```suggestion
    substituteInPlace freemind.sh --replace-fail 'which' 'type -p'
```
