From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: 2.0-unstable-2024-12-22 -> 2.0-unstable-2024-12-31
Date: Thu, 02 Jan 2025 21:52:58 +0000
Message-ID: <369735.rc1901291652@nixpkgs.nixlore.dev>
In-Reply-To: <369735.patch.a846ccc8806b@nixpkgs.nixlore.dev>
References: <369735@nixpkgs.nixlore.dev> <369735.patch.a846ccc8806b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369735#discussion_r1901291652
X-GitHub-Login: paparodeo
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

I think this should be:
```
$result = SWIG_AppendOutput($result, o);
```
which will fill in the 3rd param based on the return type. looking at the generated code it appears that sometimes the wrapped function returns void and other times returns non void (bool in one case).

https://www.swig.org/Release/CHANGES.current
```
2024-06-15: vadz
            [Python] #2907 Fix returning null from functions with output
            parameters.  Ensures OUTPUT and INOUT typemaps are handled
            consistently wrt return type.

            New declaration of SWIG_Python_AppendOutput is now:

              SWIG_Python_AppendOutput(PyObject* result, PyObject* obj, int is_void);

            The 3rd parameter is new and the new $isvoid special variable
            should be passed to it, indicating whether or not the wrapped
            function returns void. If SWIG_Python_AppendOutput is currently being
            used and a completely backwards compatible (but technically incorrect)
            solution is required, then pass 1 for the is_void parameter.

            Also consider replacing with:

              SWIG_AppendOutput(PyObject* result, PyObject* obj);

            which calls SWIG_Python_AppendOutput with same parameters but adding $isvoid
            for final parameter.

	    *** POTENTIAL INCOMPATIBILITY ***
```

(I had to make a similar fix recently but that familiar with swig)
