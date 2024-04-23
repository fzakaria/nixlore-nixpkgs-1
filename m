From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Tue, 23 Apr 2024 08:38:48 +0000
Message-ID: <296461.rc1575873797@nixpkgs.nixlore.dev>
In-Reply-To: <296461.patch.f4ab77543498@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.patch.f4ab77543498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1575873797
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/conda/0001-conda_exe.patch b/pkgs/development/python-modules/conda/0001-conda_exe.patch
> @@ -0,0 +1,51 @@
> [...]
> ++            "CONDA_EXE": sys.executable,
> ++            # do not confuse with os.path.join, we are joining paths with ; or : delimiters
> ++            "PYTHONPATH": os.pathsep.join(
> ++                [CONDA_SOURCE_ROOT, os.environ.get("PYTHONPATH", "")] + [path for path in sys.path if "site-packages" in path]
> ++            ),
> ++            "_CE_M": "-m",
> ++            "_CE_CONDA": "conda",
> ++            "CONDA_PYTHON_EXE": sys.executable,

> while the basic functionality does work, I think the patch for conda I added makes it really fragile. Setting the environment variable PYTHONPATH breaks the conda executable, which brings it full circle to this comment:

Could you walk us through the patch? When is `context.dev` true? Is the difference that upstream sets a clean `PYTHONPATH` that only refers to the conda environment and your patch propagates the dependencies of the `conda` script itself (`sys.path`)? Why was that required?
