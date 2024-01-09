From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ebpf-usb python application
Date: Tue, 09 Jan 2024 05:20:10 +0000
Message-ID: <279488.rc1445636968@nixpkgs.nixlore.dev>
In-Reply-To: <279488.patch.fbe398d402a0@nixpkgs.nixlore.dev>
References: <279488@nixpkgs.nixlore.dev> <279488.patch.fbe398d402a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279488#discussion_r1445636968
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eb/ebpf-usb/package.nix b/pkgs/by-name/eb/ebpf-usb/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "francisrstokes";
> +    repo = "ebpf-usb";
> +    rev = "3ab6f0d8c6ece51bbb5cc5e05daa4008eccd70e8";
> +    sha256 = "n3ttFej9sroTqAOgyAejwKT+aMt/z7HlVPV6CVGPNUQ=";
> +  };
> +
> +  nativeBuildInputs = [ bcc makeWrapper ];

```suggestion
  makeWrapperArgs = [
    "--set PYTHONUNBUFFERED 1"
  ];
```
