From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octavePackages.netcdf: 1.0.17 -> 1.0.18 & fixes
Date: Fri, 17 Jan 2025 16:41:55 +0000
Message-ID: <344457.c2598760148@nixpkgs.nixlore.dev>
In-Reply-To: <344457@nixpkgs.nixlore.dev>
References: <344457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344457#issuecomment-2598760148
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar, I believe this PR is ready to go. netcdf is updated and it passes its tests inside of Octave. The netcdf octave package relies on libnetcdf at runtime, so moving it from `buildInputs` to `propagatedInputs` should let it propagate into the final Octave environment.
```
octave:1> pkg test netcdf
Testing functions in package 'netcdf':

Integrated test scripts:

                                                                                  [ CPU    /  CLOCK ]
  ..-env/share/octave/octave_packages/netcdf-1.0.18/test_netcdf.m
Using NetCDF library version "4.9.2 of Mar 14 2023 22:22:24 $"
run test_netcdf_constant..............   OK
run test_netcdf_create................   OK
run test_netcdf_low_level_interface...   OK
run test_netcdf_unlim.................   OK
run test_netcdf_datatypes.............   OK
run test_netcdf_scalar_variable.......   OK
run test_netcdf_attributes............   OK
run test_netcdf_high_level_interface..   OK
run test_netcdf_ncwriteschema.........   OK
run test_netcdf_ncwriteschema_unlim...   OK
run test_netcdf_ncwriteschema_chunking   OK
run test_netcdf_ncwriteschema_group...   OK
run test_netcdf_user_types............   OK
run bug_47014.........................   OK
 pass    1/1    [ 0.078s /  0.078s]

Fixed test scripts:

                                                        total time (CPU / CLOCK)  [   0.1s /    0.1s]
Summary:

  PASS                                1
  FAIL                                0
```

There are still issues with Perl's locale being called, but that is solved by #359121.
```
$ nix-shell -I "nixpkgs=$(pwd)" -p 'octave.withPackages (os: with os; [ netcdf ])'
...
Executing writeRequiredOctavePackagesPhase
building '/nix/store/gy9kglyiy6nlfif9mmijajqhnzgapvbm-octave-9.2.0-pkgs-setup-hook.drv'...
building '/nix/store/l3j9vsm9ln2frl04657kynzsq6wbpbfi-octave-9.2.0-env.drv'...
created 6 symlinks in user environment
Can't exec "locale": No such file or directory at /nix/store/4zi0kvynzy1w4xnx7kshgm4pwlp36cli-texinfo-7.1/share/texinfo/Texinfo/Translations.pm line 86.
Use of uninitialized value in split at /nix/store/4zi0kvynzy1w4xnx7kshgm4pwlp36cli-texinfo-7.1/share/texinfo/Texinfo/Translations.pm line 86.
Can't exec "locale": No such file or directory at /nix/store/4zi0kvynzy1w4xnx7kshgm4pwlp36cli-texinfo-7.1/share/texinfo/Texinfo/Translations.pm line 86.
Use of uninitialized value in split at /nix/store/4zi0kvynzy1w4xnx7kshgm4pwlp36cli-texinfo-7.1/share/texinfo/Texinfo/Translations.pm line 86.
Can't exec "locale": No such file or directory at /nix/store/4zi0kvynzy1w4xnx7kshgm4pwlp36cli-texinfo-7.1/share/texinfo/Texinfo/Translations.pm line 86.
Use of uninitialized value in split at /nix/store/4zi0kvynzy1w4xnx7kshgm4pwlp36cli-texinfo-7.1/share/texinfo/Texinfo/Translations.pm line 86.
Can't exec "locale": No such file or directory at /nix/store/4zi0kvynzy1w4xnx7kshgm4pwlp36cli-texinfo-7.1/share/texinfo/Texinfo/Translations.pm line 86.
Use of uninitialized value in split at /nix/store/4zi0kvynzy1w4xnx7kshgm4pwlp36cli-texinfo-7.1/share/texinfo/Texinfo/Translations.pm line 86.
Can't exec "locale": No such file or directory at /nix/store/4zi0kvynzy1w4xnx7kshgm4pwlp36cli-texinfo-7.1/share/texinfo/Texinfo/Translations.pm line 86.
Use of uninitialized value in split at /nix/store/4zi0kvynzy1w4xnx7kshgm4pwlp36cli-texinfo-7.1/share/texinfo/Texinfo/Translations.pm line 86.
Can't exec "locale": No such file or directory at /nix/store/4zi0kvynzy1w4xnx7kshgm4pwlp36cli-texinfo-7.1/share/texinfo/Texinfo/Translations.pm line 86.
Use of uninitialized value in split at /nix/store/4zi0kvynzy1w4xnx7kshgm4pwlp36cli-texinfo-7.1/share/texinfo/Texinfo/Translations.pm line 86.
Can't exec "locale": No such file or directory at /nix/store/4zi0kvynzy1w4xnx7kshgm4pwlp36cli-texinfo-7.1/share/texinfo/Texinfo/Translations.pm line 86.
Use of uninitialized value in split at /nix/store/4zi0kvynzy1w4xnx7kshgm4pwlp36cli-texinfo-7.1/share/texinfo/Texinfo/Translations.pm line 86.
Can't exec "locale": No such file or directory at /nix/store/4zi0kvynzy1w4xnx7kshgm4pwlp36cli-texinfo-7.1/share/texinfo/Texinfo/Translations.pm line 86.
Use of uninitialized value in split at /nix/store/4zi0kvynzy1w4xnx7kshgm4pwlp36cli-texinfo-7.1/share/texinfo/Texinfo/Translations.pm line 86.
Can't exec "locale": No such file or directory at /nix/store/4zi0kvynzy1w4xnx7kshgm4pwlp36cli-texinfo-7.1/share/texinfo/Texinfo/Translations.pm line 86.
Use of uninitialized value in split at /nix/store/4zi0kvynzy1w4xnx7kshgm4pwlp36cli-texinfo-7.1/share/texinfo/Texinfo/Translations.pm line 86.
Can't exec "locale": No such file or directory at /nix/store/4zi0kvynzy1w4xnx7kshgm4pwlp36cli-texinfo-7.1/share/texinfo/Texinfo/Translations.pm line 86.
Use of uninitialized value in split at /nix/store/4zi0kvynzy1w4xnx7kshgm4pwlp36cli-texinfo-7.1/share/texinfo/Texinfo/Translations.pm line 86.
For information about changes from previous versions of the netcdf package, run 'news netcdf'.
error: ignoring const execution_exception& while preparing to exit
program_PATH to change to is: /nix/store/fxylqp1c9cv94rvdxqz38a9nph1iff3l-octave-9.2.0-env/bin:/nix/store/yqiln8ffhhi3viavz92jkpj80708ybb6-octave-9.2.0/bin
Recurse to propagated-build-input: /nix/store/fxylqp1c9cv94rvdxqz38a9nph1iff3l-octave-9.2.0-env
Recurse to propagated-build-input: /nix/store/dhdj33m8d7hcvy8n68mxizh77cq7mbnz-octave-9.2.0-netcdf-1.0.18
wrapping `/nix/store/fxylqp1c9cv94rvdxqz38a9nph1iff3l-octave-9.2.0-env/bin/octave-config-9.2.0'...
wrapping `/nix/store/fxylqp1c9cv94rvdxqz38a9nph1iff3l-octave-9.2.0-env/bin/octave-9.2.0'...
wrapping `/nix/store/fxylqp1c9cv94rvdxqz38a9nph1iff3l-octave-9.2.0-env/bin/mkoctfile-9.2.0'...
wrapping `/nix/store/fxylqp1c9cv94rvdxqz38a9nph1iff3l-octave-9.2.0-env/bin/octave-cli'...
wrapping `/nix/store/fxylqp1c9cv94rvdxqz38a9nph1iff3l-octave-9.2.0-env/bin/octave-cli-9.2.0'...
wrapping `/nix/store/fxylqp1c9cv94rvdxqz38a9nph1iff3l-octave-9.2.0-env/bin/mkoctfile'...
wrapping `/nix/store/fxylqp1c9cv94rvdxqz38a9nph1iff3l-octave-9.2.0-env/bin/octave-config'...
wrapping `/nix/store/fxylqp1c9cv94rvdxqz38a9nph1iff3l-octave-9.2.0-env/bin/octave'...
```
