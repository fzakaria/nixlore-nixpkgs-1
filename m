From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imager: init at 4.4-01
Date: Sun, 12 Jan 2025 17:32:59 +0000
Message-ID: <367248.rc1912498505@nixpkgs.nixlore.dev>
In-Reply-To: <367248.rc1898074720@nixpkgs.nixlore.dev>
References: <367248@nixpkgs.nixlore.dev> <367248.rc1898074720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367248#discussion_r1912498505
X-GitHub-Login: smaret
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

Done in ecefcd7
