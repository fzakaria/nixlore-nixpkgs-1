From: "volfyd" <volfyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.chromadb
Date: Sat, 21 Sep 2024 16:04:00 +0000
Message-ID: <312068.c2365236799@nixpkgs.nixlore.dev>
In-Reply-To: <312068@nixpkgs.nixlore.dev>
References: <312068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312068#issuecomment-2365236799
X-GitHub-Login: volfyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also https://github.com/NixOS/nixpkgs/pull/319053 . There is a discussion

> IMHO, we should disable [onnxruntime_ENABLE_CPUINFO](https://github.com/microsoft/onnxruntime/blob/983fd8393aa30b0c788275ea6e513a614274e1ba/cmake/CMakeLists.txt#L229) on aarch64. Anyone has another opinion?

but I don't think that was actually done.

For the time being, this overlay works on nixpkgs-unstable to get open-webui working. The cpuinfo code doesn't work in the build environment, but it does work outside the build environment (I think) and so this overlay will let you skip the checks.
```
_: prev: {
  pythonPackagesExtensions =
    prev.pythonPackagesExtensions
    ++ [
      (
        _: python-prev: {
          rapidocr-onnxruntime = python-prev.rapidocr-onnxruntime.overridePythonAttrs (self: {
            pythonImportsCheck =
              if python-prev.stdenv.isLinux && python-prev.stdenv.isAarch64
              then []
              else ["rapidocr_onnxruntime"];
            doCheck = !(python-prev.stdenv.isLinux && python-prev.stdenv.isAarch64);
            meta = self.meta // {broken = false;};
          });

          chromadb = python-prev.chromadb.overridePythonAttrs (self: {
            pythonImportsCheck =
              if python-prev.stdenv.isLinux && python-prev.stdenv.isAarch64
              then []
              else ["chromadb"];
            doCheck = !(python-prev.stdenv.isLinux && python-prev.stdenv.isAarch64);
            meta = self.meta // {broken = false;};
          });

          langchain-chroma = python-prev.langchain-chroma.overridePythonAttrs (_: {
            pythonImportsCheck =
              if python-prev.stdenv.isLinux && python-prev.stdenv.isAarch64
              then []
              else ["langchain_chroma"];
            doCheck = !(python-prev.stdenv.isLinux && python-prev.stdenv.isAarch64);
          });
        }
      )
    ];
};
```
(edited to make the overlay not do anything unless linux/aarch64)
