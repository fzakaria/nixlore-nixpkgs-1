From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: immich-machine-learning-1.118.2
Date: Mon, 17 Feb 2025 14:38:10 +0000
Message-ID: <352113.c2663315861@nixpkgs.nixlore.dev>
In-Reply-To: <352113@nixpkgs.nixlore.dev>
References: <352113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352113#issuecomment-2663315861
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So now the failure was related to my onnxruntime patch here: https://github.com/NixOS/nixpkgs/pull/357656/files. This patches the onnx library to the nix store path for onnxruntime. But these libs are copied into the python-version of the onnxruntime, and the python version of onnxruntime does not have a dep on the non-python version, so this store path can get GC-ed out from under it. To fix it, I can't come up with a clean way other than just creating the runtime link and ignoring the duplicated files:

```
  pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
    (pyFinal: pyPrev: {
      # the non-python package patched the lib search path to inside itself. But, the python package does not
      # hold a runtime buildInputs dep on the non-python version, so that path may not exist.
      # Just ensure python-onnxruntime pulls down the non-python one as well,
      # and don'y worry about the duplicated files for now.
      onnxruntime =
        let
          onnxruntime = final.onnxruntime.override {
            python3Packages = pyPrev;
            pythonSupport = true;
          };
        in
        (pyPrev.onnxruntime.override { inherit onnxruntime; }).overridePythonAttrs (old: {
          buildInputs = old.buildInputs ++ [ onnxruntime ];
        });
    })
  ];
```

Now, with all of this, my immich is using my t1000 for face detection and smart search. Facial recognition does not use the GPU. Perhaps this is because of mxnet? but it does not matter much, it seems like even on the cpu it is blazing fast.
