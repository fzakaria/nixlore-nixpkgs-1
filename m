From: "haras-unicorn" <haras-unicorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpt4all-cuda: fix CUDA initialization
Date: Mon, 16 Sep 2024 20:27:58 +0000
Message-ID: <342251.c2353928130@nixpkgs.nixlore.dev>
In-Reply-To: <342251@nixpkgs.nixlore.dev>
References: <342251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342251#issuecomment-2353928130
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have this in my config so i just copied it over from there and it works for me but someone elses confirmation would be nice :)

```nix
      environment.systemPackages = with pkgs; [
        (gpt4all-cuda.overrideAttrs (final: prev: {
          nativeBuildInputs = (prev.nativeBuildInputs or [ ]) ++ [
            pkgs.autoAddDriverRunpath
          ];
        }))
      ];
```
