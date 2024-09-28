From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xen: init at 4.19.0
Date: Sat, 28 Sep 2024 20:14:52 +0000
Message-ID: <345171.rc1779748745@nixpkgs.nixlore.dev>
In-Reply-To: <345171.rc1779744606@nixpkgs.nixlore.dev>
References: <345171@nixpkgs.nixlore.dev> <345171.rc1779744606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345171#discussion_r1779748745
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -17550,6 +17550,10 @@ self: super: with self; {
>      inherit (pkgs) graphviz;
>    };
>  
> +  xen = toPythonModule (pkgs.xen-slim.override {

...Python module is not required for qubes, as qubes has its own qubes-vmm-xen based off xen-slim, and we can only include relevant xen changes, but I wanted to add xen python package itself for easier testing.
