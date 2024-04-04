From: "spk" <spk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upsun: init at 5.0.12
Date: Thu, 04 Apr 2024 12:56:01 +0000
Message-ID: <299451.rc1551630132@nixpkgs.nixlore.dev>
In-Reply-To: <299451.rc1551621287@nixpkgs.nixlore.dev>
References: <299451@nixpkgs.nixlore.dev> <299451.rc1551621287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299451#discussion_r1551630132
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upsun/package.nix b/pkgs/by-name/up/upsun/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +      aarch64-linux = "sha256-ZraS/PqSPL/kcj5o6hzDdL70IV2IWXOma6OHCiXIDQc=";
> +    }.${stdenvNoCC.system} or (throw "${pname}-${version}: ${stdenvNoCC.system} is unsupported.");
> +  };
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  sourceRoot = ".";

Without it I have an error `install: cannot stat 'upsun': No such file or directory`
