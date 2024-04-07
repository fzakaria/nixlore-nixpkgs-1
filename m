From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxruntime: fix build with cudaSupport
Date: Sun, 07 Apr 2024 14:40:25 +0000
Message-ID: <293768.rc1554988920@nixpkgs.nixlore.dev>
In-Reply-To: <293768.patch.41f735c5940a@nixpkgs.nixlore.dev>
References: <293768@nixpkgs.nixlore.dev> <293768.patch.41f735c5940a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293768#discussion_r1554988920
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnxruntime/default.nix b/pkgs/development/python-modules/onnxruntime/default.nix

```
❯ nom build -I nixpkgs=flake:github:NiklasGollenstede/nixpkgs/fix-python.onnxruntime-with-CUDA -f '<nixpkgs>' --arg config '{ cudaSupport = true; allowUnfree = true; }' python3Packages.onnxruntime
...

       error: assertion '((lib).isString value)' failed

       at /nix/store/w2kk2izcn1vsj4jfb9mhql8pr0q8d0v5-source/lib/strings.nix:813:5:

          812|     assert (lib.isString feature);
          813|     assert (lib.isString value);
             |     ^
          814|     cmakeOptionType "string" feature value;
```
