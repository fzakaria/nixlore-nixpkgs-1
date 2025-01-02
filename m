From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: 2.0-unstable-2024-12-22 -> 2.0-unstable-2024-12-31
Date: Thu, 02 Jan 2025 22:46:06 +0000
Message-ID: <369735.rc1901325475@nixpkgs.nixlore.dev>
In-Reply-To: <369735.rc1901291652@nixpkgs.nixlore.dev>
References: <369735@nixpkgs.nixlore.dev> <369735.rc1901291652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369735#discussion_r1901325475
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/openroad/swig43-compat.patch b/pkgs/applications/science/electronics/openroad/swig43-compat.patch
> @@ -0,0 +1,30 @@
> [...]
> +--- a/src/odb/src/swig/python/dbtypes.i
> ++++ b/src/odb/src/swig/python/dbtypes.i
> +@@ -271,7 +271,7 @@ WRAP_OBJECT_RETURN_REF(odb::dbViaParams, params_return)
> +   swig_type_info *tf = SWIG_TypeQuery("odb::dbShape" "*");
> +   for(std::vector<odb::dbShape>::iterator it = $1->begin(); it != $1->end(); it++) {
> +     PyObject *o = SWIG_NewInstanceObj(&(*it), tf, 0);
> +-    $result = SWIG_Python_AppendOutput($result, o);
> ++    $result = SWIG_Python_AppendOutput($result, o, 0);

Can you add your insight into a proper fix to https://github.com/The-OpenROAD-Project/OpenROAD/issues/6451 @paparodeo ?
