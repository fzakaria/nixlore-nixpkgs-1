From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] projecthelper: init at 0.5.1
Date: Sun, 28 Apr 2024 21:26:07 +0000
Message-ID: <292183.rc1582397015@nixpkgs.nixlore.dev>
In-Reply-To: <292183.rc1582396927@nixpkgs.nixlore.dev>
References: <292183@nixpkgs.nixlore.dev> <292183.rc1582396927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292183#discussion_r1582397015
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projecthelper/package.nix b/pkgs/by-name/pr/projecthelper/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  pname = "projecthelper";
> +  version = "0.5.1";
> +  src = fetchurl {
> +    url = urlMap.${system};
> +    sha256 = shaMap.${system};
> +  };
> +
> +  sourceRoot = ".";

preferably `stripRoot = false` isn't needed either, which is likely the case if you pull the source
