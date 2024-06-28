From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lunapnr: init at 0.1.6
Date: Fri, 28 Jun 2024 13:34:29 +0000
Message-ID: <323156.rc1658756442@nixpkgs.nixlore.dev>
In-Reply-To: <323156.patch.5f626a0077ca@nixpkgs.nixlore.dev>
References: <323156@nixpkgs.nixlore.dev> <323156.patch.5f626a0077ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323156#discussion_r1658756442
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunapnr/package.nix b/pkgs/by-name/lu/lunapnr/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    hash = "sha256-Xyt+isrMmy3MaN3cv1gsx3tOM30KLnbcaWJYgKhwjRU=";
> +  };
> +
> +  patchPhase = ''
> +    cp -r ${tinysvgpp}/* contrib/tinysvgpp
> +    substituteInPlace contrib/CMakeLists.txt \
> +      --replace-fail 'find_package(Git REQUIRED)' ''' \
> +      --replace-fail 'if(NOT EXISTS tinysvgpp/CMakeLists.txt)' 'if(FALSE)'

Removed this condition because it fails even with the `tinysvgpp/CMakeLists.txt` file existing. Should I add in a comment for it? If so, where?
