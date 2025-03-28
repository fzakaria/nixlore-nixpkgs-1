From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.grug-far-nvim: init at 20250304
Date: Fri, 28 Mar 2025 10:02:25 +0000
Message-ID: <387099.c2760793865@nixpkgs.nixlore.dev>
In-Reply-To: <387099@nixpkgs.nixlore.dev>
References: <387099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387099#issuecomment-2760793865
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on darwin with:
```
structuredAttrs is enabled
Sourcing luarocks-move-data-hook.sh
Using luarocksMoveDataHook
Sourcing vim-gen-doc-hook
Sourcing vim-command-check-hook.sh
Using vimCommandCheckHook
Sourcing neovim-require-check-hook.sh
Using neovimRequireCheckHook
Sourcing luarocks-check-hook.sh
Sourcing vim-command-check-hook.sh
Using vimCommandCheckHook
Sourcing neovim-require-check-hook.sh
Using neovimRequireCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/ksajd0h6vmjpn62p9ccvswy0k2fmls49-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase
nvim --headless --noplugin -u ./scripts/minimal_init.lua -l ./scripts/test_cli.lua
Total number of cases: 110
Total number of groups: 17

tests/base/test_close.lua: X
tests/base/test_goto.lua: XXX
tests/base/test_history.lua: XXXXX
tests/base/test_inputs.lua: XXXX
tests/base/test_instance_api.lua: XX
tests/base/test_lua_interpreter.lua: XXXXXX
tests/base/test_open.lua: XXXXXXXXXXX
tests/base/test_opts.lua: o
tests/base/test_preview.lua: X
tests/base/test_quickfix.lua: XX
tests/base/test_replace.lua: XXXXXXXX
tests/base/test_search.lua: XXXXXXXXXXXXXXXXXXXXXXXX
tests/base/test_sync.lua: XXXXX
tests/base/test_toggle_flags.lua: X
tests/base/test_toggle_instance.lua: XX
tests/base/test_ui.lua: XXXXXXXXXXXXXXXXXXXXXXXXXX
tests/base/test_utils.lua: oooooooo

Fails (101) and Notes (101)
FAIL in tests/base/test_close.lua | closes without error: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_close.lua:11
NOTE in tests/base/test_close.lua | closes without error: Skip case due to error(s) in hooks.

FAIL in tests/base/test_goto.lua | can goto given location: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_goto.lua:11
NOTE in tests/base/test_goto.lua | can goto given location: Skip case due to error(s) in hooks.

FAIL in tests/base/test_goto.lua | can goto given location with count: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_goto.lua:11
NOTE in tests/base/test_goto.lua | can goto given location with count: Skip case due to error(s) in hooks.

FAIL in tests/base/test_goto.lua | can goto given location when only window in tabpage: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_goto.lua:11
NOTE in tests/base/test_goto.lua | can goto given location when only window in tabpage: Skip case due to error(s) in hooks.

FAIL in tests/base/test_history.lua | can manually save and reload from history: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_history.lua:12
NOTE in tests/base/test_history.lua | can manually save and reload from history: Skip case due to error(s) in hooks.

FAIL in tests/base/test_history.lua | auto-saves to history on replace: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_history.lua:12
NOTE in tests/base/test_history.lua | auto-saves to history on replace: Skip case due to error(s) in hooks.

FAIL in tests/base/test_history.lua | auto-saves to history on sync all: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_history.lua:12
NOTE in tests/base/test_history.lua | auto-saves to history on sync all: Skip case due to error(s) in hooks.

FAIL in tests/base/test_history.lua | dedupes last history entry: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_history.lua:12
NOTE in tests/base/test_history.lua | dedupes last history entry: Skip case due to error(s) in hooks.

FAIL in tests/base/test_history.lua | replacement interpreter swaps when reloading from history: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_history.lua:12
NOTE in tests/base/test_history.lua | replacement interpreter swaps when reloading from history: Skip case due to error(s) in hooks.

FAIL in tests/base/test_inputs.lua | can goto a specific input: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_inputs.lua:11
NOTE in tests/base/test_inputs.lua | can goto a specific input: Skip case due to error(s) in hooks.

FAIL in tests/base/test_inputs.lua | can goto first input: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_inputs.lua:11
NOTE in tests/base/test_inputs.lua | can goto first input: Skip case due to error(s) in hooks.

FAIL in tests/base/test_inputs.lua | can goto next input: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_inputs.lua:11
NOTE in tests/base/test_inputs.lua | can goto next input: Skip case due to error(s) in hooks.

FAIL in tests/base/test_inputs.lua | can goto prev input: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_inputs.lua:11
NOTE in tests/base/test_inputs.lua | can goto prev input: Skip case due to error(s) in hooks.

FAIL in tests/base/test_instance_api.lua | can create instance, open, close and kill it: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_instance_api.lua:11
NOTE in tests/base/test_instance_api.lua | can create instance, open, close and kill it: Skip case due to error(s) in hooks.

FAIL in tests/base/test_instance_api.lua | can update instance prefills: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_instance_api.lua:11
NOTE in tests/base/test_instance_api.lua | can update instance prefills: Skip case due to error(s) in hooks.

FAIL in tests/base/test_lua_interpreter.lua | can search with replace interpreter: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_lua_interpreter.lua:11
NOTE in tests/base/test_lua_interpreter.lua | can search with replace interpreter: Skip case due to error(s) in hooks.

FAIL in tests/base/test_lua_interpreter.lua | can search within line range with replace interpreter: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_lua_interpreter.lua:11
NOTE in tests/base/test_lua_interpreter.lua | can search within line range with replace interpreter: Skip case due to error(s) in hooks.

FAIL in tests/base/test_lua_interpreter.lua | search can report eval error from replace interpreter: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_lua_interpreter.lua:11
NOTE in tests/base/test_lua_interpreter.lua | search can report eval error from replace interpreter: Skip case due to error(s) in hooks.

FAIL in tests/base/test_lua_interpreter.lua | can replace with replace interpreter: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_lua_interpreter.lua:11
NOTE in tests/base/test_lua_interpreter.lua | can replace with replace interpreter: Skip case due to error(s) in hooks.

FAIL in tests/base/test_lua_interpreter.lua | replace can report eval error from replace interpreter: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_lua_interpreter.lua:11
NOTE in tests/base/test_lua_interpreter.lua | replace can report eval error from replace interpreter: Skip case due to error(s) in hooks.

FAIL in tests/base/test_lua_interpreter.lua | can replace with replace interpreter within buf range: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_lua_interpreter.lua:11
NOTE in tests/base/test_lua_interpreter.lua | can replace with replace interpreter within buf range: Skip case due to error(s) in hooks.

FAIL in tests/base/test_open.lua | can open a given location: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_open.lua:11
NOTE in tests/base/test_open.lua | can open a given location: Skip case due to error(s) in hooks.

FAIL in tests/base/test_open.lua | can open a location with count: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_open.lua:11
NOTE in tests/base/test_open.lua | can open a location with count: Skip case due to error(s) in hooks.

FAIL in tests/base/test_open.lua | can open next location: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_open.lua:11
NOTE in tests/base/test_open.lua | can open next location: Skip case due to error(s) in hooks.

FAIL in tests/base/test_open.lua | can open prev location: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_open.lua:11
NOTE in tests/base/test_open.lua | can open prev location: Skip case due to error(s) in hooks.

FAIL in tests/base/test_open.lua | can open a given location when only window in tabpage: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_open.lua:11
NOTE in tests/base/test_open.lua | can open a given location when only window in tabpage: Skip case due to error(s) in hooks.

FAIL in tests/base/test_open.lua | can open a given location with left preferredLocation: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_open.lua:11
NOTE in tests/base/test_open.lua | can open a given location with left preferredLocation: Skip case due to error(s) in hooks.

FAIL in tests/base/test_open.lua | can open a given location with right preferredLocation: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_open.lua:11
NOTE in tests/base/test_open.lua | can open a given location with right preferredLocation: Skip case due to error(s) in hooks.

FAIL in tests/base/test_open.lua | can open a given location with above preferredLocation: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_open.lua:11
NOTE in tests/base/test_open.lua | can open a given location with above preferredLocation: Skip case due to error(s) in hooks.

FAIL in tests/base/test_open.lua | can open a given location with below preferredLocation: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_open.lua:11
NOTE in tests/base/test_open.lua | can open a given location with below preferredLocation: Skip case due to error(s) in hooks.

FAIL in tests/base/test_open.lua | respects exclude filetype when opening location: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_open.lua:11
NOTE in tests/base/test_open.lua | respects exclude filetype when opening location: Skip case due to error(s) in hooks.

FAIL in tests/base/test_open.lua | respects exclude function when opening location: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_open.lua:11
NOTE in tests/base/test_open.lua | respects exclude function when opening location: Skip case due to error(s) in hooks.

FAIL in tests/base/test_preview.lua | can preview a given location: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_preview.lua:11
NOTE in tests/base/test_preview.lua | can preview a given location: Skip case due to error(s) in hooks.

FAIL in tests/base/test_quickfix.lua | can open quickfix list: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_quickfix.lua:11
NOTE in tests/base/test_quickfix.lua | can open quickfix list: Skip case due to error(s) in hooks.

FAIL in tests/base/test_quickfix.lua | can open quickfix list with deleted lines: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_quickfix.lua:11
NOTE in tests/base/test_quickfix.lua | can open quickfix list with deleted lines: Skip case due to error(s) in hooks.

FAIL in tests/base/test_replace.lua | can replace with replace string: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_replace.lua:11
NOTE in tests/base/test_replace.lua | can replace with replace string: Skip case due to error(s) in hooks.

FAIL in tests/base/test_replace.lua | can replace within one file: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_replace.lua:11
NOTE in tests/base/test_replace.lua | can replace within one file: Skip case due to error(s) in hooks.

FAIL in tests/base/test_replace.lua | can replace within one dir: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_replace.lua:11
NOTE in tests/base/test_replace.lua | can replace within one dir: Skip case due to error(s) in hooks.

FAIL in tests/base/test_replace.lua | can replace within one dir with spaces: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_replace.lua:11
NOTE in tests/base/test_replace.lua | can replace within one dir with spaces: Skip case due to error(s) in hooks.

FAIL in tests/base/test_replace.lua | can replace within multiple dirs with spaces: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_replace.lua:11
NOTE in tests/base/test_replace.lua | can replace within multiple dirs with spaces: Skip case due to error(s) in hooks.

FAIL in tests/base/test_replace.lua | can replace with empty string: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_replace.lua:11
NOTE in tests/base/test_replace.lua | can replace with empty string: Skip case due to error(s) in hooks.

FAIL in tests/base/test_replace.lua | is prevented from replacing with blacklisted flags: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_replace.lua:11
NOTE in tests/base/test_replace.lua | is prevented from replacing with blacklisted flags: Skip case due to error(s) in hooks.

FAIL in tests/base/test_replace.lua | can replace with within buffer range: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_replace.lua:11
NOTE in tests/base/test_replace.lua | can replace with within buffer range: Skip case due to error(s) in hooks.

FAIL in tests/base/test_search.lua | can search for some string: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_search.lua:10
NOTE in tests/base/test_search.lua | can search for some string: Skip case due to error(s) in hooks.

FAIL in tests/base/test_search.lua | can search for some string with placeholders on: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_search.lua:10
NOTE in tests/base/test_search.lua | can search for some string with placeholders on: Skip case due to error(s) in hooks.

FAIL in tests/base/test_search.lua | reports error from rg: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_search.lua:10
NOTE in tests/base/test_search.lua | reports error from rg: Skip case due to error(s) in hooks.

FAIL in tests/base/test_search.lua | can search with flags: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_search.lua:10
NOTE in tests/base/test_search.lua | can search with flags: Skip case due to error(s) in hooks.

FAIL in tests/base/test_search.lua | can search with particular file in paths: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_search.lua:10
NOTE in tests/base/test_search.lua | can search with particular file in paths: Skip case due to error(s) in hooks.

FAIL in tests/base/test_search.lua | can search with particular dir in paths: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_search.lua:10
NOTE in tests/base/test_search.lua | can search with particular dir in paths: Skip case due to error(s) in hooks.

FAIL in tests/base/test_search.lua | can search with particular file in flags: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_search.lua:10
NOTE in tests/base/test_search.lua | can search with particular file in flags: Skip case due to error(s) in hooks.

FAIL in tests/base/test_search.lua | can search with file filter: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_search.lua:10
NOTE in tests/base/test_search.lua | can search with file filter: Skip case due to error(s) in hooks.

FAIL in tests/base/test_search.lua | can search with multiple file filters: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_search.lua:10
NOTE in tests/base/test_search.lua | can search with multiple file filters: Skip case due to error(s) in hooks.

FAIL in tests/base/test_search.lua | can search with replace string: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_search.lua:10
NOTE in tests/base/test_search.lua | can search with replace string: Skip case due to error(s) in hooks.

FAIL in tests/base/test_search.lua | can search with replace string, with dotall: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_search.lua:10
NOTE in tests/base/test_search.lua | can search with replace string, with dotall: Skip case due to error(s) in hooks.

FAIL in tests/base/test_search.lua | can search with empty replace string: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_search.lua:10
NOTE in tests/base/test_search.lua | can search with empty replace string: Skip case due to error(s) in hooks.

FAIL in tests/base/test_search.lua | can search with replace string with showReplaceDiff off: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_search.lua:10
NOTE in tests/base/test_search.lua | can search with replace string with showReplaceDiff off: Skip case due to error(s) in hooks.

FAIL in tests/base/test_search.lua | can search with no matches: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_search.lua:10
NOTE in tests/base/test_search.lua | can search with no matches: Skip case due to error(s) in hooks.

FAIL in tests/base/test_search.lua | can search for some string with many matches: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_search.lua:10
NOTE in tests/base/test_search.lua | can search for some string with many matches: Skip case due to error(s) in hooks.

FAIL in tests/base/test_search.lua | can search and edit search: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_search.lua:10
NOTE in tests/base/test_search.lua | can search and edit search: Skip case due to error(s) in hooks.

FAIL in tests/base/test_search.lua | can search for visual selection inside one line: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_search.lua:10
NOTE in tests/base/test_search.lua | can search for visual selection inside one line: Skip case due to error(s) in hooks.

FAIL in tests/base/test_search.lua | searches full line visual selection: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_search.lua:10
NOTE in tests/base/test_search.lua | searches full line visual selection: Skip case due to error(s) in hooks.

FAIL in tests/base/test_search.lua | searches first line of multiline visual selection: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_search.lua:10
NOTE in tests/base/test_search.lua | searches first line of multiline visual selection: Skip case due to error(s) in hooks.

FAIL in tests/base/test_search.lua | can trim long lines during search: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_search.lua:10
NOTE in tests/base/test_search.lua | can trim long lines during search: Skip case due to error(s) in hooks.

FAIL in tests/base/test_search.lua | respects disabled maxLineLength: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_search.lua:10
NOTE in tests/base/test_search.lua | respects disabled maxLineLength: Skip case due to error(s) in hooks.

FAIL in tests/base/test_search.lua | can search within full line range: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_search.lua:10
NOTE in tests/base/test_search.lua | can search within full line range: Skip case due to error(s) in hooks.

FAIL in tests/base/test_search.lua | can search within partial line range: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_search.lua:10
NOTE in tests/base/test_search.lua | can search within partial line range: Skip case due to error(s) in hooks.

FAIL in tests/base/test_search.lua | will error out on bad buffer-range: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_search.lua:10
NOTE in tests/base/test_search.lua | will error out on bad buffer-range: Skip case due to error(s) in hooks.

FAIL in tests/base/test_sync.lua | can sync all: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_sync.lua:11
NOTE in tests/base/test_sync.lua | can sync all: Skip case due to error(s) in hooks.

FAIL in tests/base/test_sync.lua | can sync all with changes ignoring deleted lines: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_sync.lua:11
NOTE in tests/base/test_sync.lua | can sync all with changes ignoring deleted lines: Skip case due to error(s) in hooks.

FAIL in tests/base/test_sync.lua | is prevented when multiline search: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_sync.lua:11
NOTE in tests/base/test_sync.lua | is prevented when multiline search: Skip case due to error(s) in hooks.

FAIL in tests/base/test_sync.lua | can sync individual line: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_sync.lua:11
NOTE in tests/base/test_sync.lua | can sync individual line: Skip case due to error(s) in hooks.

FAIL in tests/base/test_sync.lua | can sync all within buffer range: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_sync.lua:11
NOTE in tests/base/test_sync.lua | can sync all within buffer range: Skip case due to error(s) in hooks.

FAIL in tests/base/test_toggle_flags.lua | can toggle one flag: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_toggle_flags.lua:10
NOTE in tests/base/test_toggle_flags.lua | can toggle one flag: Skip case due to error(s) in hooks.

FAIL in tests/base/test_toggle_instance.lua | can toggle instance: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_toggle_instance.lua:10
NOTE in tests/base/test_toggle_instance.lua | can toggle instance: Skip case due to error(s) in hooks.

FAIL in tests/base/test_toggle_instance.lua | can toggle instance after deletion of buffer: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_toggle_instance.lua:10
NOTE in tests/base/test_toggle_instance.lua | can toggle instance after deletion of buffer: Skip case due to error(s) in hooks.

FAIL in tests/base/test_ui.lua | can disable keymaps and they disappear from UI: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_ui.lua:11
NOTE in tests/base/test_ui.lua | can disable keymaps and they disappear from UI: Skip case due to error(s) in hooks.

FAIL in tests/base/test_ui.lua | can open with icons disabled: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_ui.lua:11
NOTE in tests/base/test_ui.lua | can open with icons disabled: Skip case due to error(s) in hooks.

FAIL in tests/base/test_ui.lua | can open with help line disabled: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_ui.lua:11
NOTE in tests/base/test_ui.lua | can open with help line disabled: Skip case due to error(s) in hooks.

FAIL in tests/base/test_ui.lua | can launch with :GrugFar: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_ui.lua:11
NOTE in tests/base/test_ui.lua | can launch with :GrugFar: Skip case due to error(s) in hooks.

FAIL in tests/base/test_ui.lua | can launch with :GrugFar ripgrep: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_ui.lua:11
NOTE in tests/base/test_ui.lua | can launch with :GrugFar ripgrep: Skip case due to error(s) in hooks.

FAIL in tests/base/test_ui.lua | can search manually on insert leave or normal mode change: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_ui.lua:11
NOTE in tests/base/test_ui.lua | can search manually on insert leave or normal mode change: Skip case due to error(s) in hooks.

FAIL in tests/base/test_ui.lua | p in empty input will not include newline: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_ui.lua:11
NOTE in tests/base/test_ui.lua | p in empty input will not include newline: Skip case due to error(s) in hooks.

FAIL in tests/base/test_ui.lua | p - multiline in empty input will not include newline: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_ui.lua:11
NOTE in tests/base/test_ui.lua | p - multiline in empty input will not include newline: Skip case due to error(s) in hooks.

FAIL in tests/base/test_ui.lua | p on last line of input will work: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_ui.lua:11
NOTE in tests/base/test_ui.lua | p on last line of input will work: Skip case due to error(s) in hooks.

FAIL in tests/base/test_ui.lua | p in middle of input will work: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_ui.lua:11
NOTE in tests/base/test_ui.lua | p in middle of input will work: Skip case due to error(s) in hooks.

FAIL in tests/base/test_ui.lua | p on first line of multiline input will work: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_ui.lua:11
NOTE in tests/base/test_ui.lua | p on first line of multiline input will work: Skip case due to error(s) in hooks.

FAIL in tests/base/test_ui.lua | Vp in empty input will not include newline: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_ui.lua:11
NOTE in tests/base/test_ui.lua | Vp in empty input will not include newline: Skip case due to error(s) in hooks.

FAIL in tests/base/test_ui.lua | Vp on last line of input will work: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_ui.lua:11
NOTE in tests/base/test_ui.lua | Vp on last line of input will work: Skip case due to error(s) in hooks.

FAIL in tests/base/test_ui.lua | P (above) in empty input will not include newline: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_ui.lua:11
NOTE in tests/base/test_ui.lua | P (above) in empty input will not include newline: Skip case due to error(s) in hooks.

FAIL in tests/base/test_ui.lua | P (above) - multiline in empty input will not include newline: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_ui.lua:11
NOTE in tests/base/test_ui.lua | P (above) - multiline in empty input will not include newline: Skip case due to error(s) in hooks.

FAIL in tests/base/test_ui.lua | P (above) on last line of input will work: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_ui.lua:11
NOTE in tests/base/test_ui.lua | P (above) on last line of input will work: Skip case due to error(s) in hooks.

FAIL in tests/base/test_ui.lua | P (above) in middle of input will work: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_ui.lua:11
NOTE in tests/base/test_ui.lua | P (above) in middle of input will work: Skip case due to error(s) in hooks.

FAIL in tests/base/test_ui.lua | P (above) on first line of multiline input will work: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_ui.lua:11
NOTE in tests/base/test_ui.lua | P (above) on first line of multiline input will work: Skip case due to error(s) in hooks.

FAIL in tests/base/test_ui.lua | VP (above) in empty input will not include newline: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_ui.lua:11
NOTE in tests/base/test_ui.lua | VP (above) in empty input will not include newline: Skip case due to error(s) in hooks.

FAIL in tests/base/test_ui.lua | VP (above) on last line of input will work: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_ui.lua:11
NOTE in tests/base/test_ui.lua | VP (above) on last line of input will work: Skip case due to error(s) in hooks.

FAIL in tests/base/test_ui.lua | o in empty input does not break into next input: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_ui.lua:11
NOTE in tests/base/test_ui.lua | o in empty input does not break into next input: Skip case due to error(s) in hooks.

FAIL in tests/base/test_ui.lua | o on last line of input does not break into next input: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_ui.lua:11
NOTE in tests/base/test_ui.lua | o on last line of input does not break into next input: Skip case due to error(s) in hooks.

FAIL in tests/base/test_ui.lua | can change border style for help window: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_ui.lua:11
NOTE in tests/base/test_ui.lua | can change border style for help window: Skip case due to error(s) in hooks.

FAIL in tests/base/test_ui.lua | can change border style for history window: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_ui.lua:11
NOTE in tests/base/test_ui.lua | can change border style for history window: Skip case due to error(s) in hooks.

FAIL in tests/base/test_ui.lua | can change border style for preview window: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_ui.lua:11
NOTE in tests/base/test_ui.lua | can change border style for preview window: Skip case due to error(s) in hooks.

FAIL in tests/base/test_ui.lua | can conceal long lines: ...luajit2.1-mini.test-0.15.0-1/share/lua/5.1/mini/test.lua:2325: (mini.test) Failed to make connection to child Neovim with the following error:
    Vim:connection failed: connection refused
  Traceback:
    ...able-1.5.15-1.drv-0/source/lua/grug-far/test/helpers.lua:168
    tests/base/test_ui.lua:11
NOTE in tests/base/test_ui.lua | can conceal long lines: Skip case due to error(s) in hooks.

make: *** [Makefile:7: test] Error 1

```
