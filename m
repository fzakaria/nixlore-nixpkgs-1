From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpt4all-cuda: fix CUDA initialization
Date: Tue, 17 Sep 2024 12:51:14 +0000
Message-ID: <342251.c2355674766@nixpkgs.nixlore.dev>
In-Reply-To: <342251@nixpkgs.nixlore.dev>
References: <342251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342251#issuecomment-2355674766
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @VeilSilence Since you reported the original issue. Do you have a sec to test this? Lmk if you need an explanation on how to :)

```nix
{
  pkgs ?
    import (fetchTarball {
      url = "https://github.com/haras-unicorn/nixpkgs/archive/06c5b53ca56092bc65c2f6f30e31c8eeb87cbb7e.tar.gz";
    }) {
      config = {
        allowUnfree = true;
      };
    },
}:
pkgs.mkShell {
  buildInputs = [pkgs.gpt4all-cuda];
}
```
I made this shell, and build/launched gpt4all inside shell. gpt4all see cuda device, so if my test is correct, this merge request indeed fix this issue.
