From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio-kes: Init at 2025-03-12T09-35-18Z
Date: Sun, 04 May 2025 13:02:15 +0000
Message-ID: <403852.rc2072613106@nixpkgs.nixlore.dev>
In-Reply-To: <403852.patch.3f3927f752db@nixpkgs.nixlore.dev>
References: <403852@nixpkgs.nixlore.dev> <403852.patch.3f3927f752db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403852#discussion_r2072613106
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minio-kes/package.nix b/pkgs/by-name/mi/minio-kes/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "minio";
> +    repo = "kes";
> +    rev = version;
> +    hash = "sha256-S2RdYe07MbQ2xTJLOHYG7rHWxzEeZn6JwjyuWDbkTkY=";
> +  };
> +
> +  vendorHash = "sha256-+n1yiAD7STcf73fpkQEPczHK0Pv2ESkdBE8KA4pNsBk=";

```suggestion
  vendorHash = "sha256-+n1yiAD7STcf73fpkQEPczHK0Pv2ESkdBE8KA4pNsBk=";
  
  env.CGO_ENABLED = 0;
  ldflags = [
    "-s"
    "-w"
  ];
```
