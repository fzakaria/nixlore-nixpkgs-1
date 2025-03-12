From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313: cython and pyliblo with liblo throws cython-0.29.37.1 not supported for interpreter python3.13 error
Date: Wed, 12 Mar 2025 16:56:19 +0000
Message-ID: <389149.c2718529752@nixpkgs.nixlore.dev>
In-Reply-To: <389149@nixpkgs.nixlore.dev>
References: <389149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389149#issuecomment-2718529752
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python313Packages.cython_0
```
cython> running build_ext
cython> building 'Cython.Plex.Scanners' extension
cython> creating build/temp.linux-x86_64-cpython-313/build/source/Cython/Plex
cython> gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/h8wi6kwl1cywxr3f22836vgrrb11fvlb-libxcrypt-4.4.38/include -fPIC -I/nix/store/1031nlccnpdp7ljbjm4ja0q7gqadsl3m-python3-3.13.2/include/python3.13 -c /build/source/Cython/Plex/Scanners.c -o build/temp.linux-x86_64-cpython-313/build/source/Cython/Plex/Scanners.o
cython> /nix/store/ki4if6b0w5bqv8dc5lrjp8xm7wjy9dlf-bash-5.2p37/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8): No such file or directory
cython> /build/source/Cython/Plex/Scanners.c:843:1: warning: 'Py_UNICODE' is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
cython>   843 | static CYTHON_INLINE size_t __Pyx_Py_UNICODE_strlen(const Py_UNICODE *u) {
cython>       | ^~~~~~
cython> /build/source/Cython/Plex/Scanners.c: In function '__Pyx_Py_UNICODE_strlen':
cython> /build/source/Cython/Plex/Scanners.c:844:5: warning: 'Py_UNICODE' is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
cython>   844 |     const Py_UNICODE *u_end = u;
cython>       |     ^~~~~
cython> /build/source/Cython/Plex/Scanners.c: In function '__Pyx_PyInt_As_long':
cython> /build/source/Cython/Plex/Scanners.c:10821:27: error: too few arguments to function '_PyLong_AsByteArray'
cython> 10821 |                 int ret = _PyLong_AsByteArray((PyLongObject *)v,
cython>       |                           ^~~~~~~~~~~~~~~~~~~
cython> In file included from /nix/store/1031nlccnpdp7ljbjm4ja0q7gqadsl3m-python3-3.13.2/include/python3.13/longobject.h:107,
cython>                  from /nix/store/1031nlccnpdp7ljbjm4ja0q7gqadsl3m-python3-3.13.2/include/python3.13/Python.h:81,
cython>                  from /build/source/Cython/Plex/Scanners.c:21:
cython> /nix/store/1031nlccnpdp7ljbjm4ja0q7gqadsl3m-python3-3.13.2/include/python3.13/cpython/longobject.h:111:17: note: declared here
cython>   111 | PyAPI_FUNC(int) _PyLong_AsByteArray(PyLongObject* v,
cython>       |                 ^~~~~~~~~~~~~~~~~~~
cython> /build/source/Cython/Plex/Scanners.c: In function '__Pyx_PyInt_As_int':
cython> /build/source/Cython/Plex/Scanners.c:11017:27: error: too few arguments to function '_PyLong_AsByteArray'
cython> 11017 |                 int ret = _PyLong_AsByteArray((PyLongObject *)v,
cython>       |                           ^~~~~~~~~~~~~~~~~~~
cython> /nix/store/1031nlccnpdp7ljbjm4ja0q7gqadsl3m-python3-3.13.2/include/python3.13/cpython/longobject.h:111:17: note: declared here
cython>   111 | PyAPI_FUNC(int) _PyLong_AsByteArray(PyLongObject* v,
cython>       |                 ^~~~~~~~~~~~~~~~~~~
cython> error: command '/nix/store/gj9lra51hwhxnhz05jqk5lh03wipamv0-gcc-wrapper-14-20241116/bin/gcc' failed with exit code 1
cython> 
cython> ERROR Backend subprocess exited when trying to invoke build_wheel
```
python313Pacakges.pyliblo with cython 3.x
```
pyliblo> Executing setuptoolsBuildPhase
pyliblo> setup.py build flags: ''
pyliblo> /nix/store/chyqbfba0snalr78365hpd8imklspb4k-python3.12-setuptools-75.8.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py:270: UserWarning: Unknown distribution option: 'test_suite'
pyliblo>   warnings.warn(msg)
pyliblo> running bdist_wheel
pyliblo> running build
pyliblo> running build_ext
pyliblo> [1/1] Cythonizing src/liblo.pyx
pyliblo> /nix/store/xcbj7giv259kv23j0baqkhs7qf6ndmz0-python3.12-cython-3.0.11-1/lib/python3.12/site-packages/Cython/Compiler/Main.py:381: FutureWarning: Cython directive 'language_level' not set, using '3str' for now (Py3). This has changed from earlier releases! File: /build/pyliblo-0.10.0/src/liblo.pxd
pyliblo>   tree = Parsing.p_module(s, pxd, full_module_name)
pyliblo> performance hint: src/liblo.pyx:286:5: Exception check on '_err_handler' will always require the GIL to be acquired.
pyliblo> Possible solutions:
pyliblo>         1. Declare '_err_handler' as 'noexcept' if you control the definition and you're sure you don't want the function to raise exceptions.
pyliblo>         2. Use an 'int' return type on '_err_handler' to allow an error code to be returned.
pyliblo> 
pyliblo> Error compiling Cython file:
pyliblo> ------------------------------------------------------------
pyliblo> ...
pyliblo>         # class)
pyliblo>         cb = struct(func=_weakref_method(func), user_data=user_data)
pyliblo>         # keep a reference to the callback data around
pyliblo>         self._keep_refs.append(cb)
pyliblo> 
pyliblo>         lo_server_add_method(self._server, p, t, _msg_callback, <void*>cb)
pyliblo>                                                  ^
pyliblo> ------------------------------------------------------------
pyliblo> 
pyliblo> src/liblo.pyx:457:49: Cannot assign type 'int (const_char *, const_char *, lo_arg **, int, lo_message, void *) except? -1 nogil' to 'lo_method_handler' (alias of 'int (*)(const_char *, const_char *, lo_arg **, int, lo_message, void *) noexcept'). Exception values are incompatible. Suggest adding 'noexcept' to the type of '_msg_callback'.
pyliblo> 
pyliblo> Error compiling Cython file:
pyliblo> ------------------------------------------------------------
pyliblo> ...
pyliblo>         cb_data = struct(start_func=_weakref_method(start_handler),
pyliblo>                          end_func=_weakref_method(end_handler),
pyliblo>                          user_data=user_data)
pyliblo>         self._keep_refs.append(cb_data)
pyliblo> 
pyliblo>         lo_server_add_bundle_handlers(self._server, _bundle_start_callback,
pyliblo>                                                     ^
pyliblo> ------------------------------------------------------------
pyliblo> 
pyliblo> src/liblo.pyx:512:52: Cannot assign type 'int (lo_timetag, void *) except? -1 nogil' to 'lo_bundle_start_handler' (alias of 'int (*)(lo_timetag, void *) noexcept'). Exception values are incompatible. Suggest adding 'noexcept' to the type of '_bundle_start_callback'.
pyliblo> 
pyliblo> Error compiling Cython file:
pyliblo> ------------------------------------------------------------
pyliblo> ...
pyliblo>                          end_func=_weakref_method(end_handler),
pyliblo>                          user_data=user_data)
pyliblo>         self._keep_refs.append(cb_data)
pyliblo> 
pyliblo>         lo_server_add_bundle_handlers(self._server, _bundle_start_callback,
pyliblo>                                       _bundle_end_callback, <void*>cb_data)
pyliblo>                                       ^
pyliblo> ------------------------------------------------------------
pyliblo> 
pyliblo> src/liblo.pyx:513:38: Cannot assign type 'int (void *) except? -1 nogil' to 'lo_bundle_end_handler' (alias of 'int (*)(void *) noexcept'). Exception values are incompatible. Suggest adding 'noexcept' to the type of '_bundle_end_callback'.
pyliblo> 
pyliblo> Error compiling Cython file:
pyliblo> ------------------------------------------------------------
pyliblo> ...
pyliblo>         else:
pyliblo>             cs = NULL
pyliblo> 
pyliblo>         global __exception
pyliblo>         __exception = None
pyliblo>         self._server = lo_server_new_with_proto(cs, proto, _err_handler)
pyliblo>                                                            ^
pyliblo> ------------------------------------------------------------
pyliblo> 
pyliblo> src/liblo.pyx:600:59: Cannot assign type 'void (int, const_char *, const_char *) except * nogil' to 'lo_err_handler' (alias of 'void (*)(int, const_char *, const_char *) noexcept'). Exception values are incompatible. Suggest adding 'noexcept' to the type of '_err_handler'.
pyliblo> 
pyliblo> Error compiling Cython file:
pyliblo> ------------------------------------------------------------
pyliblo> ...
pyliblo>         # make sure python can handle threading
pyliblo>         PyEval_InitThreads()
pyliblo> 
pyliblo>         global __exception
pyliblo>         __exception = None
pyliblo>         self._server_thread = lo_server_thread_new_with_proto(cs, proto, _err_handler)
pyliblo>                                                                          ^
pyliblo> ------------------------------------------------------------
pyliblo> 
pyliblo> src/liblo.pyx:699:73: Cannot assign type 'void (int, const_char *, const_char *) except * nogil' to 'lo_err_handler' (alias of 'void (*)(int, const_char *, const_char *) noexcept'). Exception values are incompatible. Suggest adding 'noexcept' to the type of '_err_handler'.
pyliblo> Traceback (most recent call last):
pyliblo>   File "/build/pyliblo-0.10.0/nix_run_setup", line 8, in <module>
pyliblo>     exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
pyliblo>   File "setup.py", line 54, in <module>
pyliblo>     setup(
pyliblo>   File "/nix/store/chyqbfba0snalr78365hpd8imklspb4k-python3.12-setuptools-75.8.0/lib/python3.12/site-packages/setuptools/__init__.py", line 117, in setup
pyliblo>     return distutils.core.setup(**attrs)
pyliblo>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
pyliblo>   File "/nix/store/chyqbfba0snalr78365hpd8imklspb4k-python3.12-setuptools-75.8.0/lib/python3.12/site-packages/setuptools/_distutils/core.py", line 186, in setup
pyliblo>     return run_commands(dist)
pyliblo>            ^^^^^^^^^^^^^^^^^^
pyliblo>   File "/nix/store/chyqbfba0snalr78365hpd8imklspb4k-python3.12-setuptools-75.8.0/lib/python3.12/site-packages/setuptools/_distutils/core.py", line 202, in run_commands
pyliblo>     dist.run_commands()
pyliblo>   File "/nix/store/chyqbfba0snalr78365hpd8imklspb4k-python3.12-setuptools-75.8.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py", line 983, in run_commands
pyliblo>     self.run_command(cmd)
pyliblo>   File "/nix/store/chyqbfba0snalr78365hpd8imklspb4k-python3.12-setuptools-75.8.0/lib/python3.12/site-packages/setuptools/dist.py", line 999, in run_command
pyliblo>     super().run_command(command)
pyliblo>   File "/nix/store/chyqbfba0snalr78365hpd8imklspb4k-python3.12-setuptools-75.8.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py", line 1002, in run_command
pyliblo>     cmd_obj.run()
pyliblo>   File "/nix/store/chyqbfba0snalr78365hpd8imklspb4k-python3.12-setuptools-75.8.0/lib/python3.12/site-packages/setuptools/command/bdist_wheel.py", line 379, in run
pyliblo>     self.run_command("build")
pyliblo>   File "/nix/store/chyqbfba0snalr78365hpd8imklspb4k-python3.12-setuptools-75.8.0/lib/python3.12/site-packages/setuptools/_distutils/cmd.py", line 339, in run_command
pyliblo>     self.distribution.run_command(command)
pyliblo>   File "/nix/store/chyqbfba0snalr78365hpd8imklspb4k-python3.12-setuptools-75.8.0/lib/python3.12/site-packages/setuptools/dist.py", line 999, in run_command
pyliblo>     super().run_command(command)
pyliblo>   File "/nix/store/chyqbfba0snalr78365hpd8imklspb4k-python3.12-setuptools-75.8.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py", line 1002, in run_command
pyliblo>     cmd_obj.run()
pyliblo>   File "/nix/store/chyqbfba0snalr78365hpd8imklspb4k-python3.12-setuptools-75.8.0/lib/python3.12/site-packages/setuptools/_distutils/command/build.py", line 136, in run
pyliblo>     self.run_command(cmd_name)
pyliblo>   File "/nix/store/chyqbfba0snalr78365hpd8imklspb4k-python3.12-setuptools-75.8.0/lib/python3.12/site-packages/setuptools/_distutils/cmd.py", line 339, in run_command
pyliblo>     self.distribution.run_command(command)
pyliblo>   File "/nix/store/chyqbfba0snalr78365hpd8imklspb4k-python3.12-setuptools-75.8.0/lib/python3.12/site-packages/setuptools/dist.py", line 999, in run_command
pyliblo>     super().run_command(command)
pyliblo>   File "/nix/store/chyqbfba0snalr78365hpd8imklspb4k-python3.12-setuptools-75.8.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py", line 1002, in run_command
pyliblo>     cmd_obj.run()
pyliblo>   File "/nix/store/chyqbfba0snalr78365hpd8imklspb4k-python3.12-setuptools-75.8.0/lib/python3.12/site-packages/setuptools/_distutils/command/build_ext.py", line 365, in run
pyliblo>     self.build_extensions()
pyliblo>   File "/nix/store/chyqbfba0snalr78365hpd8imklspb4k-python3.12-setuptools-75.8.0/lib/python3.12/site-packages/setuptools/_distutils/command/build_ext.py", line 481, in build_extensions
pyliblo>     self._build_extensions_serial()
pyliblo>   File "/nix/store/chyqbfba0snalr78365hpd8imklspb4k-python3.12-setuptools-75.8.0/lib/python3.12/site-packages/setuptools/_distutils/command/build_ext.py", line 507, in _build_extensions_serial
pyliblo>     self.build_extension(ext)
pyliblo>   File "/nix/store/xcbj7giv259kv23j0baqkhs7qf6ndmz0-python3.12-cython-3.0.11-1/lib/python3.12/site-packages/Cython/Distutils/build_ext.py", line 130, in build_extension
pyliblo>     new_ext = cythonize(
pyliblo>               ^^^^^^^^^^
pyliblo>   File "/nix/store/xcbj7giv259kv23j0baqkhs7qf6ndmz0-python3.12-cython-3.0.11-1/lib/python3.12/site-packages/Cython/Build/Dependencies.py", line 1154, in cythonize
pyliblo>     cythonize_one(*args)
pyliblo>   File "/nix/store/xcbj7giv259kv23j0baqkhs7qf6ndmz0-python3.12-cython-3.0.11-1/lib/python3.12/site-packages/Cython/Build/Dependencies.py", line 1321, in cythonize_one
pyliblo>     raise CompileError(None, pyx_file)
pyliblo> Cython.Compiler.Errors.CompileError: src/liblo.pyx
```
