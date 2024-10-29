From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper-sws-extension: init at 2.12.1
Date: Tue, 29 Oct 2024 12:37:19 +0000
Message-ID: <285832.rc1820714821@nixpkgs.nixlore.dev>
In-Reply-To: <285832.patch.bca4b1c8ac75@nixpkgs.nixlore.dev>
References: <285832@nixpkgs.nixlore.dev> <285832.patch.bca4b1c8ac75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285832#discussion_r1820714821
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reaper-sws-extension/package.nix b/pkgs/by-name/re/reaper-sws-extension/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "sws";
> +    rev = "a3693ad52ed16fe95ac0a570971656b6c9337f26";
> +    hash = "sha256-ALntLopjjzZaBsSapzuV4WCkmaUvcR8DtiWI+pvE8g4=";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ php perl git pkg-config gtk3 ];

```suggestion
  nativeBuildInputs = [ cmake pkg-config php perl git ];
  buildInputs = [ gtk3 ];
  strictDeps = true;
```
