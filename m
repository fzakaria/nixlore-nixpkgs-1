From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imager: init at 4.4-01
Date: Thu, 26 Dec 2024 19:24:45 +0000
Message-ID: <367248.rc1898074720@nixpkgs.nixlore.dev>
In-Reply-To: <367248@nixpkgs.nixlore.dev>
References: <367248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367248#discussion_r1898074720
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imager/wrapper.patch b/pkgs/by-name/im/imager/wrapper.patch
> @@ -0,0 +1,20 @@
> [...]
> ++  PYTHONPATH="${GAG_ROOT_DIR}/${GAG_EXEC_SYSTEM}/python"
> ++else
> ++  PYTHONPATH="${GAG_ROOT_DIR}/${GAG_EXEC_SYSTEM}/python:${PYTHONPATH}"
> ++fi
> ++export PYTHONPATH
> ++export LD_LIBRARY_PATH=${GAG_ROOT_DIR}/${GAG_EXEC_SYSTEM}/lib/
> ++me=`basename $0`
> ++exec ${GAG_ROOT_DIR}/${GAG_EXEC_SYSTEM}/bin/${me} ${*}

Wait, if this is a new wrapper script, then we should implement this via `make(Binary)Wrapper` instead
