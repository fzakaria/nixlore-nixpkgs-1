From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faiss: 1.8.0->1.9.0
Date: Sat, 12 Oct 2024 15:05:00 +0000
Message-ID: <341418.c2408594713@nixpkgs.nixlore.dev>
In-Reply-To: <341418@nixpkgs.nixlore.dev>
References: <341418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341418#issuecomment-2408594713
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The removal of `passthru` in `faiss`:

```
  passthru = {
    inherit cudaSupport cudaPackages pythonSupport;
```

broke pass thru attributes of python bindings:

```
$ nix repl -f.
nix-repl> python3Packages.faiss.passthru
  cudaPackages = «error: attribute 'cudaPackages' missing»;
  cudaSupport = «error: attribute 'cudaSupport' missing»;
  pythonSupport = «error: attribute 'pythonSupport' missing»;
```

Should those be removed from bindings? Or restored in the library?
