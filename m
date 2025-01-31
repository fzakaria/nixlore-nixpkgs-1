From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: use `writableTmpDirAsHomeHook`
Date: Fri, 31 Jan 2025 08:33:34 +0000
Message-ID: <378110.rc1936865138@nixpkgs.nixlore.dev>
In-Reply-To: <378110.patch.6f6f5736b38a@nixpkgs.nixlore.dev>
References: <378110@nixpkgs.nixlore.dev> <378110.patch.6f6f5736b38a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378110#discussion_r1936865138
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apx/package.nix b/pkgs/by-name/ap/apx/package.nix
> @@ -46,8 +46,6 @@ buildGoModule rec {
>      install -Dm444 README.md -t $out/share/docs/apx
>      install -Dm444 COPYING.md $out/share/licenses/apx/LICENSE
>  
> -    # Create a temp writable home-dir so apx outputs completions without error
> -    export HOME=$(mktemp -d)

You didn't had to add the hook for this package ?
