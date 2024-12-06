From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Fri, 06 Dec 2024 11:21:30 +0000
Message-ID: <274052.c2522937307@nixpkgs.nixlore.dev>
In-Reply-To: <274052@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#issuecomment-2522937307
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
gyp info spawn args [ 'BUILDTYPE=Release', '-C', 'build' ]
make: Entering directory '/private/tmp/nix-build-draupnir-modules-2.0.0-beta.8.drv-0/node_modules/better-sqlite3/build'
  TOUCH ba23eeee118cd63e16015df367567cb043fed872.intermediate
  ACTION deps_sqlite3_gyp_locate_sqlite3_target_copy_builtin_sqlite3 ba23eeee118cd63e16015df367567cb043fed872.intermediate
  TOUCH Release/obj.target/deps/locate_sqlite3.stamp
  CC(target) Release/obj.target/sqlite3/gen/sqlite3/sqlite3.o
  LIBTOOL-STATIC Release/sqlite3.a
Traceback (most recent call last):
  File "/private/tmp/nix-build-draupnir-modules-2.0.0-beta.8.drv-0/node_modules/better-sqlite3/build/gyp-mac-tool", line 772, in <module>
    sys.exit(main(sys.argv[1:]))
             ^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-draupnir-modules-2.0.0-beta.8.drv-0/node_modules/better-sqlite3/build/gyp-mac-tool", line 29, in main
    exit_code = executor.Dispatch(args)
                ^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-draupnir-modules-2.0.0-beta.8.drv-0/node_modules/better-sqlite3/build/gyp-mac-tool", line 44, in Dispatch
    return getattr(self, method)(*args[1:])
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-draupnir-modules-2.0.0-beta.8.drv-0/node_modules/better-sqlite3/build/gyp-mac-tool", line 278, in ExecFilterLibtool
    libtoolout = subprocess.Popen(cmd_list, stderr=subprocess.PIPE, env=env)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/2djmffykchgm4q4j7ylv7xgkg441mp2j-python3-3.12.7/lib/python3.12/subprocess.py", line 1026, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/2djmffykchgm4q4j7ylv7xgkg441mp2j-python3-3.12.7/lib/python3.12/subprocess.py", line 1955, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: 'libtool'
make: *** [deps/sqlite3.target.mk:242: Release/sqlite3.a] Error 1
rm ba23eeee118cd63e16015df367567cb043fed872.intermediate
make: Leaving directory '/private/tmp/nix-build-draupnir-modules-2.0.0-beta.8.drv-0/node_modules/better-sqlite3/build'
gyp ERR! build error 
gyp ERR! stack Error: `make` failed with exit code: 2
gyp ERR! stack at ChildProcess.<anonymous> (/nix/store/n3yy2py144i01235yqq6ps3ah5dkynx2-nodejs-20.18.0/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:209:23)
gyp ERR! System Darwin 24.0.0
gyp ERR! command "/nix/store/n3yy2py144i01235yqq6ps3ah5dkynx2-nodejs-20.18.0/bin/node" "/nix/store/n3yy2py144i01235yqq6ps3ah5dkynx2-nodejs-20.18.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild" "--release"
gyp ERR! cwd /private/tmp/nix-build-draupnir-modules-2.0.0-beta.8.drv-0/node_modules/better-sqlite3
gyp ERR! node -v v20.18.0
gyp ERR! node-gyp -v v10.1.0
gyp ERR! not ok 
```
After adding `libtool` to `nativeBuildInputs` of `better-sqlite3` it failed with a different error saying that `-static` is an unrecognized parameter. It seems like -static only exists in Apple's toolchain? https://github.com/nodejs/node/issues/2341
