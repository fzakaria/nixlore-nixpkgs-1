From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] massdns: init at version 1.1.0
Date: Thu, 06 Jun 2024 07:38:00 +0000
Message-ID: <317046.rc1628925801@nixpkgs.nixlore.dev>
In-Reply-To: <317046.patch.9fbb1ba0c0ca@nixpkgs.nixlore.dev>
References: <317046@nixpkgs.nixlore.dev> <317046.patch.9fbb1ba0c0ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317046#discussion_r1628925801
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/massdns/package.nix b/pkgs/by-name/ma/massdns/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "blechschmidt";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-hrnAg5ErPt93RV4zobRGVtcKt4aM2tC52r08T7+vRGc=";
> +  };
> +
> +  makeFlags = [ "PREFIX=$(out)" "PROJECT_FLAGS=-DMASSDNS_REVISION='\"v${version}\"'" ];

Split this over multiple lines just so that it looks nicer.
```suggestion
  makeFlags = [
    "PREFIX=$(out)"
    "PROJECT_FLAGS=-DMASSDNS_REVISION='\"v${version}\"'"
  ];
```
