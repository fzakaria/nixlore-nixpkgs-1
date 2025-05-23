From: "onnimonni" <onnimonni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.fzf-fish: force load fishtape for the checkPhase
Date: Fri, 23 May 2025 13:06:10 +0000
Message-ID: <410155.c2904362501@nixpkgs.nixlore.dev>
In-Reply-To: <410155@nixpkgs.nixlore.dev>
References: <410155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410155#issuecomment-2904362501
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build this on my Macbook and it still fails miserably:
```
$ nix-build -A fishPlugins.fzf-fish
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
this derivation will be built:
  /nix/store/dp9k1sgs0w6bghh7zkv7dpln8mjj9ax7-fishplugin-fzf.fish-10.3.drv
building '/nix/store/dp9k1sgs0w6bghh7zkv7dpln8mjj9ax7-fishplugin-fzf.fish-10.3.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/im2blkmdh1bs3qa85a212rwnppllbjyp-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase
Script started, output file is /dev/null
TAP version 13
ok 1 var whose name is the prefix of another var
ok 2 vars containing '|'
fish: Unknown command: mock
/private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/preview_changed_file/deleted_in_working.fish (line 1): 
mock git diff "echo \$argv"
^~~^
error: tool 'git' not found
ok 3 only shows unstaged changes if file was only deleted in working tree
fish: Unknown command: mock
/private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/preview_changed_file/merge_conflict.fish (line 1): 
mock git diff "echo \$argv"
^~~^
error: tool 'git' not found
ok 4 shows merge conflicts as unmerged
fish: Unknown command: mock
/private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/preview_changed_file/modified_in_both.fish (line 1): 
mock git diff "echo \$argv"
^~~^
error: tool 'git' not found
error: tool 'git' not found
ok 5 shows staged and unstaged changes if the file is modified in both places
ok 6 correctly uses custom command to preview directories
ok 7 follows symbolic links
ok 8 displays dir contents without showing ..
fish: Unknown command: mock
/private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/base_dir_with_spaces.fish (line 1): 
mock commandline --current-token "echo tests/_resources/multi word dir/"
^~~^
fish: Unknown command: mock
/private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/base_dir_with_spaces.fish (line 2): 
mock commandline "--current-token --replace --" "echo \$argv"
^~~^
fish: Unknown command: mock
/private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/base_dir_with_spaces.fish (line 3): 
mock commandline \* ""
^~~^
commandline: Can not set commandline in non-interactive mode

/run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_directory.fish (line 1): 
commandline --current-token
^
in command substitution
        called on line 9 of file /run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_directory.fish
in function '_fzf_search_directory'
        called on line 1 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/base_dir_with_spaces.fish
in command substitution
        called on line 6 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/base_dir_with_spaces.fish

(Type 'help commandline' for related documentation)
fish: Unknown command: fd
/run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_directory.fish (line 1): 
$fd_cmd 2>/dev/null | _fzf_wrapper $fzf_arguments
^~~~~~^
in command substitution
        called on line 24 of file /run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_directory.fish
in function '_fzf_search_directory'
        called on line 1 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/base_dir_with_spaces.fish
in command substitution
        called on line 6 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/base_dir_with_spaces.fish
/run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_directory.fish (line 24): Unknown command
        set -f file_paths_selected ($fd_cmd 2>/dev/null | _fzf_wrapper $fzf_arguments)
                                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
in function '_fzf_search_directory'
        called on line 1 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/base_dir_with_spaces.fish
in command substitution
        called on line 6 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/base_dir_with_spaces.fish
not ok 9 uses current token as base directory if it ends in / and is a directory
  ---
    operator: =
    expected: "'tests/_resources/multi word dir/file 1.txt' 'tests/_resources/multi word dir/file 2.txt'"
    actual: ''
    at: /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/base_dir_with_spaces.fish:8
  ...
fish: Unknown command: mock
/private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/expands_var_in_query.fish (line 4): 
mock commandline --current-token "echo \$target"
^~~^
fish: Unknown command: mock
/private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/expands_var_in_query.fish (line 5): 
mock commandline "--current-token --replace --" "echo \$argv"
^~~^
fish: Unknown command: mock
/private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/expands_var_in_query.fish (line 6): 
mock commandline \* ""
^~~^
commandline: Can not set commandline in non-interactive mode

/run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_directory.fish (line 1): 
commandline --current-token
^
in command substitution
        called on line 9 of file /run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_directory.fish
in function '_fzf_search_directory'
        called on line 1 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/expands_var_in_query.fish
in command substitution
        called on line 1 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/expands_var_in_query.fish
in command substitution
        called on line 8 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/expands_var_in_query.fish

(Type 'help commandline' for related documentation)
fish: Unknown command: fd
/run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_directory.fish (line 1): 
$fd_cmd 2>/dev/null | _fzf_wrapper $fzf_arguments
^~~~~~^
in command substitution
        called on line 24 of file /run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_directory.fish
in function '_fzf_search_directory'
        called on line 1 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/expands_var_in_query.fish
in command substitution
        called on line 1 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/expands_var_in_query.fish
in command substitution
        called on line 8 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/expands_var_in_query.fish
/run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_directory.fish (line 24): Unknown command
        set -f file_paths_selected ($fd_cmd 2>/dev/null | _fzf_wrapper $fzf_arguments)
                                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
in function '_fzf_search_directory'
        called on line 1 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/expands_var_in_query.fish
in command substitution
        called on line 1 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/expands_var_in_query.fish
in command substitution
        called on line 8 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/expands_var_in_query.fish
usage: basename string [suffix]
       basename [-a] [-s suffix] string [...]
test: Missing argument at index 3
= file 1.txt
             ^
/private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/expands_var_in_query.fish (line 10): 
                    if test $argv
                       ^
in function '@test' with arguments 'expands\ variables\ in\ current\ token = file\ 1.txt'
        called on line 10 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/expands_var_in_query.fish
not ok 10 expands variables in current token
  ---
    operator: =
    expected: 
    actual: 'file 1.txt'
    at: /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/expands_var_in_query.fish:10
  ...
fish: Unknown command: mock
/private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/expands_~_base_dir.fish (line 5): 
mock commandline --current-token "echo \~/$temp_dir/"
^~~^
fish: Unknown command: mock
/private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/expands_~_base_dir.fish (line 6): 
mock commandline "--current-token --replace --" "string split ' ' \$argv"
^~~^
fish: Unknown command: mock
/private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/expands_~_base_dir.fish (line 7): 
mock commandline \* ""
^~~^
commandline: Can not set commandline in non-interactive mode

/run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_directory.fish (line 1): 
commandline --current-token
^
in command substitution
        called on line 9 of file /run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_directory.fish
in function '_fzf_search_directory'
        called on line 1 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/expands_~_base_dir.fish
in command substitution
        called on line 11 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/expands_~_base_dir.fish

(Type 'help commandline' for related documentation)
fish: Unknown command: fd
/run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_directory.fish (line 1): 
$fd_cmd 2>/dev/null | _fzf_wrapper $fzf_arguments
^~~~~~^
in command substitution
        called on line 24 of file /run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_directory.fish
in function '_fzf_search_directory'
        called on line 1 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/expands_~_base_dir.fish
in command substitution
        called on line 11 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/expands_~_base_dir.fish
/run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_directory.fish (line 24): Unknown command
        set -f file_paths_selected ($fd_cmd 2>/dev/null | _fzf_wrapper $fzf_arguments)
                                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
in function '_fzf_search_directory'
        called on line 1 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/expands_~_base_dir.fish
in command substitution
        called on line 11 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/expands_~_base_dir.fish
not ok 11 ~ is expanded to HOME
  ---
    operator: =
    expected: 7
    actual: 0
    at: /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/expands_~_base_dir.fish:12
  ...
fish: Unknown command: mock
/private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/no_base_dir_if_no_slash.fish (line 3): 
mock commandline --current-token "echo conf.d"
^~~^
fish: Unknown command: mock
/private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/no_base_dir_if_no_slash.fish (line 4): 
mock commandline "--current-token --replace" ""
^~~^
fish: Unknown command: mock
/private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/no_base_dir_if_no_slash.fish (line 5): 
mock commandline \* ""
^~~^
commandline: Can not set commandline in non-interactive mode

/run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_directory.fish (line 1): 
commandline --current-token
^
in command substitution
        called on line 9 of file /run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_directory.fish
in function '_fzf_search_directory'
        called on line 17 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/no_base_dir_if_no_slash.fish

(Type 'help commandline' for related documentation)
fish: Unknown command: fd
/run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_directory.fish (line 1): 
$fd_cmd 2>/dev/null | _fzf_wrapper $fzf_arguments
^~~~~~^
in command substitution
        called on line 24 of file /run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_directory.fish
in function '_fzf_search_directory'
        called on line 17 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/no_base_dir_if_no_slash.fish
/run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_directory.fish (line 24): Unknown command
        set -f file_paths_selected ($fd_cmd 2>/dev/null | _fzf_wrapper $fzf_arguments)
                                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
in function '_fzf_search_directory'
        called on line 17 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/no_base_dir_if_no_slash.fish
not ok 12 doesn't change fd's base directory if no slash on current token
  ---
    operator: =
    expected: true
    actual: false
    at: /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/no_base_dir_if_no_slash.fish:19
  ...
fish: Unknown command: mock
/private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/pass_custom_fd_opts.fish (line 12): 
mock commandline "*" ""
^~~^
commandline: Can not set commandline in non-interactive mode

/run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_directory.fish (line 1): 
commandline --current-token
^
in command substitution
        called on line 9 of file /run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_directory.fish
in function '_fzf_search_directory'
        called on line 15 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/pass_custom_fd_opts.fish

(Type 'help commandline' for related documentation)
fish: Unknown command: fd
/run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_directory.fish (line 1): 
$fd_cmd 2>/dev/null | _fzf_wrapper $fzf_arguments
^~~~~~^
in command substitution
        called on line 24 of file /run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_directory.fish
in function '_fzf_search_directory'
        called on line 15 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/pass_custom_fd_opts.fish
/run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_directory.fish (line 24): Unknown command
        set -f file_paths_selected ($fd_cmd 2>/dev/null | _fzf_wrapper $fzf_arguments)
                                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
in function '_fzf_search_directory'
        called on line 15 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/pass_custom_fd_opts.fish
not ok 13 uses fzf_fd_opts when executing fd
  ---
    operator: =
    expected: true
    actual: false
    at: /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_directory/pass_custom_fd_opts.fish:16
  ...
fish: Unknown command: mock
/private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_history/cmd_with_box_char.fish (line 6): 
mock commandline "--replace --" "echo \$argv"
^~~^
fish: Unknown command: mock
/private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_history/cmd_with_box_char.fish (line 7): 
mock commandline \* ""
^~~^
commandline: Can not set commandline in non-interactive mode

/run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_history.fish (line 1): 
commandline
^
in command substitution
        called on line 2 of file /run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_history.fish
in command substitution
        called on line 18 of file /run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_history.fish
in function '_fzf_search_history'
        called on line 1 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_history/cmd_with_box_char.fish
in command substitution
        called on line 10 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_history/cmd_with_box_char.fish

(Type 'help commandline' for related documentation)
commandline: Can not set commandline in non-interactive mode

/run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_history.fish (line 35): 
        commandline --replace -- $commands_selected
        ^
in function '_fzf_search_history'
        called on line 1 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_history/cmd_with_box_char.fish
in command substitution
        called on line 10 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_history/cmd_with_box_char.fish

(Type 'help commandline' for related documentation)
not ok 14 doesn't erase commands containing box drawing char delineator
  ---
    operator: =
    expected: "echo 'lots of │ chars"
    actual: ''
    at: /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_history/cmd_with_box_char.fish:12
  ...
fish: Unknown command: mock
/private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_history/multi_line_cmd.fish (line 18): 
mock commandline "--replace --" "echo \$argv"
^~~^
fish: Unknown command: mock
/private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_history/multi_line_cmd.fish (line 19): 
mock commandline \* ""
^~~^
commandline: Can not set commandline in non-interactive mode

/run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_history.fish (line 1): 
commandline
^
in command substitution
        called on line 2 of file /run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_history.fish
in command substitution
        called on line 18 of file /run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_history.fish
in function '_fzf_search_history'
        called on line 1 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_history/multi_line_cmd.fish
in command substitution
        called on line 22 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_history/multi_line_cmd.fish

(Type 'help commandline' for related documentation)
commandline: Can not set commandline in non-interactive mode

/run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_history.fish (line 35): 
        commandline --replace -- $commands_selected
        ^
in function '_fzf_search_history'
        called on line 1 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_history/multi_line_cmd.fish
in command substitution
        called on line 22 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_history/multi_line_cmd.fish

(Type 'help commandline' for related documentation)
not ok 15 ouputs right command
  ---
    operator: =
    expected: "function select_me echo I\\'m just testing end"
    actual: ''
    at: /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_history/multi_line_cmd.fish:25
  ...
fish: Unknown command: mock
/private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_history/multiple_cmds.fish (line 15): 
mock commandline "--replace --" "printf %s\n \$argv"
^~~^
fish: Unknown command: mock
/private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_history/multiple_cmds.fish (line 16): 
mock commandline \* ""
^~~^
commandline: Can not set commandline in non-interactive mode

/run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_history.fish (line 1): 
commandline
^
in command substitution
        called on line 2 of file /run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_history.fish
in command substitution
        called on line 18 of file /run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_history.fish
in function '_fzf_search_history'
        called on line 1 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_history/multiple_cmds.fish
in command substitution
        called on line 19 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_history/multiple_cmds.fish

(Type 'help commandline' for related documentation)
commandline: Can not set commandline in non-interactive mode

/run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_history.fish (line 35): 
        commandline --replace -- $commands_selected
        ^
in function '_fzf_search_history'
        called on line 1 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_history/multiple_cmds.fish
in command substitution
        called on line 19 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_history/multiple_cmds.fish

(Type 'help commandline' for related documentation)
not ok 16 ouputs selected commands without timestamps
  ---
    operator: =
    expected: 'git pull git status git log'
    actual: ''
    at: /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_history/multiple_cmds.fish:22
  ...
fish: Unknown command: mock
/private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_processes/outputs_only_pids.fish (line 2): 
mock commandline \* ""
^~~^
fish: Unknown command: mock
/private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_processes/outputs_only_pids.fish (line 3): 
mock commandline "--current-token --replace --" "echo \$argv"
^~~^
commandline: Can not set commandline in non-interactive mode

/run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_processes.fish (line 1): 
commandline --current-token
^
in command substitution
        called on line 2 of file /run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_processes.fish
in command substitution
        called on line 8 of file /run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_processes.fish
in function '_fzf_search_processes'
        called on line 1 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_processes/outputs_only_pids.fish
in command substitution
        called on line 7 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_processes/outputs_only_pids.fish

(Type 'help commandline' for related documentation)
exec: Failed to execute process '/bin/ps': No permission. Either suid/sgid is forbidden or you lack capabilities.
string split: missing argument
string split: missing argument
ok 17 outputs only pids
fish: Unknown command: _fzf_uninstall
/private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/uninstaller/erases_bindings_and_vars.fish (line 1): 
_fzf_uninstall >/dev/null
^~~~~~~~~~~~~^
ok 18 erases all fzf key bindings
ok 19 erases _fzf_search_vars_command
ok 20 doesn't clobber SHELL
ok 21 doesn't clobber FZF_DEFAULT_OPTS

1..21
# pass 13
# fail 8

Script done, output file is /dev/null
error: builder for '/nix/store/dp9k1sgs0w6bghh7zkv7dpln8mjj9ax7-fishplugin-fzf.fish-10.3.drv' failed with exit code 1;
       last 25 log lines:
       >       called on line 8 of file /run/current-system/sw/share/fish/vendor_functions.d/_fzf_search_processes.fish
       > in function '_fzf_search_processes'
       >  called on line 1 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_processes/outputs_only_pids.fish
       > in command substitution
       >   called on line 7 of file /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/search_processes/outputs_only_pids.fish
       >
       > (Type 'help commandline' for related documentation)
       > exec: Failed to execute process '/bin/ps': No permission. Either suid/sgid is forbidden or you lack capabilities.
       > string split: missing argument
       > string split: missing argument
       > ok 17 outputs only pids
       > fish: Unknown command: _fzf_uninstall
       > /private/tmp/nix-build-fishplugin-fzf.fish-10.3.drv-0/source/tests/uninstaller/erases_bindings_and_vars.fish (line 1):
       > _fzf_uninstall >/dev/null
       > ^~~~~~~~~~~~~^
       > ok 18 erases all fzf key bindings
       > ok 19 erases _fzf_search_vars_command
       > ok 20 doesn't clobber SHELL
       > ok 21 doesn't clobber FZF_DEFAULT_OPTS
       >
       > 1..21
       > # pass 13
       > # fail 8
       >
       > Script done, output file is /dev/null
       For full logs, run:
         nix log /nix/store/dp9k1sgs0w6bghh7zkv7dpln8mjj9ax7-fishplugin-fzf.fish-10.3.drv
```

I saw that we are already excluding some tests which are hard to run here:
https://github.com/NixOS/nixpkgs/blob/9eccdb4ee410be8a6b412ad989b5335098ea71b0/pkgs/shells/fish/plugins/fzf-fish.nix#L39-L53

Should I just add `git` and `fd`? In which package could I find the missing `mock` command?
