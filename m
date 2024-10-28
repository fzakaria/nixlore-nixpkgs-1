From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frigate: 0.13.2 -> 0.14.1
Date: Mon, 28 Oct 2024 22:08:29 +0000
Message-ID: <337388.rc1819835138@nixpkgs.nixlore.dev>
In-Reply-To: <337388.patch.62a52a1b3c46@nixpkgs.nixlore.dev>
References: <337388@nixpkgs.nixlore.dev> <337388.patch.62a52a1b3c46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337388#discussion_r1819835138
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/frigate/default.nix b/pkgs/applications/video/frigate/default.nix
> @@ -136,11 +113,12 @@ python.pkgs.buildPythonApplication rec {
> [...]
>      pyyaml
> +    pyzmq
>      requests
>      ruamel-yaml
>      scipy
>      setproctitle
> -    tensorflow
> +    tensorflow-bin

This crashes with `illegal instruction` on my older machine because apparently `tensorflow-bin` requires some newer instructions.

In normal `tensorflow`, that is configurable and documented:

https://github.com/NixOS/nixpkgs/blob/18536bf04cd71abd345f9579158841376fdd0c5a/pkgs/development/python-modules/tensorflow/default.nix#L80-L82

* Is using `tensorflow-bin` here necessary?
* Does upstream document anywhere which version it needs?
* Could we change the `tensorflow-bin` derivation so that `-bin` is added to `pname`, so one can easily see which one is in use (CC maintainers @jyp @abbradar)?
