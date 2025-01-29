From: "adjivas" <adjivas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nvim-ghost
Date: Wed, 29 Jan 2025 18:36:56 +0000
Message-ID: <332676.c2622532037@nixpkgs.nixlore.dev>
In-Reply-To: <332676@nixpkgs.nixlore.dev>
References: <332676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332676#issuecomment-2622532037
X-GitHub-Login: adjivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, there is any new about this issue? Or any idea about how we can enable this ghost_text plugin?

I added it to my Nix like this:
```
programs.nixvim = {
  enable = true;
  # ...
  extraPlugins = [
    (pkgs.vimUtils.buildVimPlugin {
      name = "nvim-ghost.nvim";
      src = builtins.fetchTarball {
        url = "https://objects.githubusercontent.com/github-production-release-asset-2e65be/301036825/a32049f0-83e3-42b9-89bb-c1d48e2cafa6?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Credential=releaseassetproduction%2F20250129%2Fus-east-1%2Fs3%2Faws4_request&X-Amz-Date=20250129T182705Z&X-Amz-Expires=300&X-Amz-Signature=a40d144f5125eb6f41f6b75051ff2eedca0a333a0977d0d1d60aa9c043b09c2a&X-Amz-SignedHeaders=host&response-content-disposition=attachment%3B%20filename%3Dnvim-ghost-linux.tar.gz&response-content-type=application%2Foctet-stream";
        sha256 = "0wxm0gh9gvsibc20ml0zw3nijjgdf2m835z4iyrp7ssplkq41p8s";
      };
    })
  ];
  # ...
```

It's add it to my /nix/store, but I'm unsure of how enable it from nixvim now
