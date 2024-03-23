From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.9.1 -> 0.10.1, ongoing cross fixes
Date: Sat, 23 Mar 2024 00:38:39 +0000
Message-ID: <297626.rc1536461773@nixpkgs.nixlore.dev>
In-Reply-To: <297626.patch.bbd4b0624689@nixpkgs.nixlore.dev>
References: <297626@nixpkgs.nixlore.dev> <297626.patch.bbd4b0624689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297626#discussion_r1536461773
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/0014-clang_incompatible_function_pointer_conversions.patch b/pkgs/development/misc/resholve/0014-clang_incompatible_function_pointer_conversions.patch
> @@ -1,42 +0,0 @@
> [...]
> - }
> - 
> - static struct PyMethodDef yajl_methods[] = {
> --    {"dumps", (PyCFunctionWithKeywords)(py_dumps), METH_VARARGS | METH_KEYWORDS,
> -+    {"dumps", (PyCFunction)(py_dumps), METH_VARARGS | METH_KEYWORDS,
> - "yajl.dumps(obj [, indent=None])\n\n\
> - Returns an encoded JSON string of the specified `obj`\n\
> - \n\

No longer need to patch yajl; dep dropped.
