From: "b-m-f" <b-m-f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jupyter: migrate service to jupyter 7 setup
Date: Sun, 05 Jan 2025 10:42:53 +0000
Message-ID: <367106.c2571581306@nixpkgs.nixlore.dev>
In-Reply-To: <367106@nixpkgs.nixlore.dev>
References: <367106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367106#issuecomment-2571581306
X-GitHub-Login: b-m-f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor  Thanks for the attention to detail!

As for the error with password generation it looks like expected behaviour to me.

The code in the notebook will run within its own execution environment, the kernel, this is isolated from the execution environment that the server itself runs within. https://docs.jupyter.org/en/latest/projects/kernels.html

 `jupyter-server` is not included there by default.

You could try the following kernel to get it to work:

```
    kernels = {
      jupyter =
        let
          env = (
            pkgs.python3.withPackages (
              ps: with ps; [
                ipykernel
                jupyter
              ]
            )
          );
        in
        {
          displayName = "Python 3 jupyter env";
          argv = [
            "${env.interpreter}"
            "-m"
            "ipykernel_launcher"
            "-f"
            "{connection_file}"
          ];
          language = "python";
          extraPaths = {
            "cool.txt" = pkgs.writeText "cool" "cool content";
          };
        };
    };

```

When the kernel is set up this way it will be selectable in the UI.
