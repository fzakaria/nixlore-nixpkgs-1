From: "0x61nas" <0x61nas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vacuum-go: init at 0.10.0
Date: Sun, 09 Jun 2024 23:29:51 +0000
Message-ID: <317713.rc1632427713@nixpkgs.nixlore.dev>
In-Reply-To: <317713.patch.7f470209e87c@nixpkgs.nixlore.dev>
References: <317713@nixpkgs.nixlore.dev> <317713.patch.7f470209e87c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317713#discussion_r1632427713
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vacuum-go/package.nix b/pkgs/by-name/va/vacuum-go/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    tests.version = testers.testVersion {
> +      package = vacuum-go;
> +      command = "vacuum version";
> +      version = "v${version}";
> +    };
> +  };
> +
> +  meta = with lib; {

could you avoid using `with lib` here because it is a problematic anti-pattern, refer to: https://github.com/NixOS/nixpkgs/issues/208242
