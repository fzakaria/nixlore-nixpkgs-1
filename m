From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: move to buildPythonPackage
Date: Fri, 29 Nov 2024 07:31:55 +0000
Message-ID: <350654.c2507236711@nixpkgs.nixlore.dev>
In-Reply-To: <350654@nixpkgs.nixlore.dev>
References: <350654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350654#issuecomment-2507236711
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the `postInstallCheck` for `pkgsStatic.ruff`.

Last lines of the log
```
   Doc-tests red_knot_python_semantic

running 6 tests
test crates/red_knot_python_semantic/src/module_name.rs - module_name::ModuleName::extend (line 176) ... FAILED
test crates/red_knot_python_semantic/src/module_name.rs - module_name::ModuleName::starts_with (line 103) ... FAILED
test crates/red_knot_python_semantic/src/module_name.rs - module_name::ModuleName::new_static (line 44) ... FAILED
test crates/red_knot_python_semantic/src/module_name.rs - module_name::ModuleName::components (line 70) ... FAILED
test crates/red_knot_python_semantic/src/module_name.rs - module_name::ModuleName::parent (line 84) ... FAILED
test crates/red_knot_python_semantic/src/module_name.rs - module_name::ModuleName::from_components (line 135) ... FAILED

failures:

---- crates/red_knot_python_semantic/src/module_name.rs - module_name::ModuleName::extend (line 176) stdout ----
error: linker `cc` not found
  |
  = note: No such file or directory (os error 2)

error: aborting due to 1 previous error

Couldn't compile the test.
---- crates/red_knot_python_semantic/src/module_name.rs - module_name::ModuleName::starts_with (line 103) stdout ----
error: linker `cc` not found
  |
  = note: No such file or directory (os error 2)

error: aborting due to 1 previous error

Couldn't compile the test.
---- crates/red_knot_python_semantic/src/module_name.rs - module_name::ModuleName::components (line 70) stdout ----
error: linker `cc` not found
  |
  = note: No such file or directory (os error 2)

error: aborting due to 1 previous error

Couldn't compile the test.
---- crates/red_knot_python_semantic/src/module_name.rs - module_name::ModuleName::parent (line 84) stdout ----
error: linker `cc` not found
  |
  = note: No such file or directory (os error 2)

error: aborting due to 1 previous error

Couldn't compile the test.
---- crates/red_knot_python_semantic/src/module_name.rs - module_name::ModuleName::from_components (line 135) stdout ----
error: linker `cc` not found
  |
  = note: No such file or directory (os error 2)

error: aborting due to 1 previous error

Couldn't compile the test.

failures:
    crates/red_knot_python_semantic/src/module_name.rs - module_name::ModuleName::components (line 70)
    crates/red_knot_python_semantic/src/module_name.rs - module_name::ModuleName::extend (line 176)
    crates/red_knot_python_semantic/src/module_name.rs - module_name::ModuleName::from_components (line 135)
    crates/red_knot_python_semantic/src/module_name.rs - module_name::ModuleName::new_static (line 44)
    crates/red_knot_python_semantic/src/module_name.rs - module_name::ModuleName::parent (line 84)
    crates/red_knot_python_semantic/src/module_name.rs - module_name::ModuleName::starts_with (line 103)

test result: FAILED. 0 passed; 6 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.25s

error: doctest failed, to rerun pass `-p red_knot_python_semantic --doc`
```
