From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] styluslabs-write: init at 2024-10-12
Date: Tue, 08 Oct 2024 20:41:50 +0000
Message-ID: <346463.rc1792482916@nixpkgs.nixlore.dev>
In-Reply-To: <346463.patch.2089b0d9617d@nixpkgs.nixlore.dev>
References: <346463@nixpkgs.nixlore.dev> <346463.patch.2089b0d9617d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346463#discussion_r1792482916
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/styluslabs-write/package.nix b/pkgs/by-name/st/styluslabs-write/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    owner = "styluslabs";
> +    repo = "Write";
> +    rev = "7110e5db87c154d28efd9507be4ab768af7403e0";
> +    hash = "sha256-/IYI/trC14IBYtYn9LkjNrMZoCn6jtQIgq0ZqnsLISs=";
> +    fetchSubmodules = true;
> +  };
> +
> +  patches = [ ./sdl2_link_dynamic.patch ];

Nit:

Could you add a quick explanation why the patch is necessary?

```suggestion
  patches = [
    # Take SDL from buildInputs rather than vendor source
    ./sdl2_link_dynamic.patch
  ];
```

It'd also be great if you could propose this upstream (or at least report it) and add a backlink to the comment.
