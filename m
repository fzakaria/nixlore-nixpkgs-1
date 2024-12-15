From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] technitium-dns-server: undo split / re-merge library and server
Date: Sun, 15 Dec 2024 20:14:07 +0000
Message-ID: <365428.rc1885839675@nixpkgs.nixlore.dev>
In-Reply-To: <365428.patch.b872d33d149c@nixpkgs.nixlore.dev>
References: <365428@nixpkgs.nixlore.dev> <365428.patch.b872d33d149c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365428#discussion_r1885839675
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/technitium-dns-server/package.nix b/pkgs/by-name/te/technitium-dns-server/package.nix
> @@ -29,7 +50,7 @@ buildDotnetModule rec {
>    # move dependencies from TechnitiumLibrary to the expected directory
>    preBuild = ''
>      mkdir -p ../TechnitiumLibrary/bin
> -    cp -r ${technitium-dns-server-library}/lib/${technitium-dns-server-library.pname}/* ../TechnitiumLibrary/bin/
> +    cp -r ${technitium-library}/lib/TechnitiumLibrary/* ../TechnitiumLibrary/bin/

```suggestion
    cp -r ${technitium-library}/lib/TechnitiumLibrary/* ../${technitium-library.pname}/bin/
```
