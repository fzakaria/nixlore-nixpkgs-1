From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fish: 3.7.1 -> 4.0
Date: Thu, 27 Feb 2025 16:44:03 +0000
Message-ID: <367229.c2688525435@nixpkgs.nixlore.dev>
In-Reply-To: <367229@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229#issuecomment-2688525435
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should patch or fix kitty if possible before shipping, given its popularity.

for pure there seems to be a trailing space now, failing a test
```
       > not ok 256 fish_title: contains shorten (2) current path
       >   ---
       >     operator: =
       >     expected: '/tm/cu/directory - fish'
       >     actual: '/tm/cu/directory - fish '
       >     at: /build/source/tests/fish_title.test.fish:32
       >   ...
```
kitty failures
```
kitty-aarch64-linux> ======================================================================
kitty-aarch64-linux> ERROR: test_fish_integration (kitty_tests.shell_integration.ShellIntegration.test_fish_integration)
kitty-aarch64-linux> ----------------------------------------------------------------------
kitty-aarch64-linux> Traceback (most recent call last):
kitty-aarch64-linux>   File "/build/source/kitty/launcher/../../kitty_tests/shell_integration.py", line 198, in test_fish_integration
kitty-aarch64-linux>     self.assert_command(pty, cmd)
kitty-aarch64-linux>     cmd = 'string match -q -- "*/build/source/shell-integration*" "$XDG_DATA_DIRS" || echo "XDD_OK"'
kitty-aarch64-linux>     completions_dir = '/build/source/shell-integration/fish/vendor_completions.d'
kitty-aarch64-linux>     fish_prompt = 'left>'
kitty-aarch64-linux>     pty = <kitty_tests.PTY object at 0xffffd87ea660>
kitty-aarch64-linux>     q = 'left>                                                                                                                                                                         <right'
kitty-aarch64-linux>     right_prompt = '<right'
kitty-aarch64-linux>     self = <kitty_tests.shell_integration.ShellIntegration testMethod=test_fish_integration>
kitty-aarch64-linux>   File "/build/source/kitty/launcher/../../kitty_tests/shell_integration.py", line 269, in assert_command
kitty-aarch64-linux>     pty.wait_till(lambda: pty.callbacks.last_cmd_cmdline == cmd, timeout_msg=lambda: f'{pty.callbacks.last_cmd_cmdline=!r} != {cmd!r}')
kitty-aarch64-linux>     cmd = 'string match -q -- "*/build/source/shell-integration*" "$XDG_DATA_DIRS" || echo "XDD_OK"'
kitty-aarch64-linux>     exit_status = 0
kitty-aarch64-linux>     pty = <kitty_tests.PTY object at 0xffffd87ea660>
kitty-aarch64-linux>     self = <kitty_tests.shell_integration.ShellIntegration testMethod=test_fish_integration>
kitty-aarch64-linux>   File "/build/source/kitty/launcher/../../kitty_tests/__init__.py", line 404, in wait_till
kitty-aarch64-linux>     raise TimeoutError(f'Timed out: {msg}. Screen contents: \n {repr(self.screen_contents())}')
kitty-aarch64-linux>     end_time = 119570.155816217
kitty-aarch64-linux>     msg = 'pty.callbacks.last_cmd_cmdline=\'\' != \'string match -q -- "*/build/source/shell-integration*" "$XDG_DATA_DIRS" || echo "XDD_OK"\''
kitty-aarch64-linux>     q = <function ShellIntegration.assert_command.<locals>.<lambda> at 0xfffff4595ee0>
kitty-aarch64-linux>     self = <kitty_tests.PTY object at 0xffffd87ea660>
kitty-aarch64-linux>     timeout = 10
kitty-aarch64-linux>     timeout_msg = <function ShellIntegration.assert_command.<locals>.<lambda> at 0xffffd92fbba0>
kitty-aarch64-linux> TimeoutError: Timed out: pty.callbacks.last_cmd_cmdline='' != 'string match -q -- "*/build/source/shell-integration*" "$XDG_DATA_DIRS" || echo "XDD_OK"'. Screen contents: 
kitty-aarch64-linux>  'left>string match -q -- "*/build/source/shell-integration*" "$XDG_DATA_DIRS" || echo "XDD_OK"                                                                                 <right\nXDD_OK\nleft>                                                                                                                                                                         <right'
kitty-aarch64-linux> 
kitty-aarch64-linux> ======================================================================
kitty-aarch64-linux> ERROR: test_fish_integration (kitty_tests.shell_integration.ShellIntegrationWithKitten.test_fish_integration)
kitty-aarch64-linux> ----------------------------------------------------------------------
kitty-aarch64-linux> Traceback (most recent call last):
kitty-aarch64-linux>   File "/build/source/kitty/launcher/../../kitty_tests/shell_integration.py", line 198, in test_fish_integration
kitty-aarch64-linux>     self.assert_command(pty, cmd)
kitty-aarch64-linux>     cmd = 'string match -q -- "*/build/source/shell-integration*" "$XDG_DATA_DIRS" || echo "XDD_OK"'
kitty-aarch64-linux>     completions_dir = '/build/source/shell-integration/fish/vendor_completions.d'
kitty-aarch64-linux>     fish_prompt = 'left>'
kitty-aarch64-linux>     pty = <kitty_tests.PTY object at 0xffffd8791940>
kitty-aarch64-linux>     q = 'left>                                                                                                                                                                         <right'
kitty-aarch64-linux>     right_prompt = '<right'
kitty-aarch64-linux>     self = <kitty_tests.shell_integration.ShellIntegrationWithKitten testMethod=test_fish_integration>
kitty-aarch64-linux>   File "/build/source/kitty/launcher/../../kitty_tests/shell_integration.py", line 269, in assert_command
kitty-aarch64-linux>     pty.wait_till(lambda: pty.callbacks.last_cmd_cmdline == cmd, timeout_msg=lambda: f'{pty.callbacks.last_cmd_cmdline=!r} != {cmd!r}')
kitty-aarch64-linux>     cmd = 'string match -q -- "*/build/source/shell-integration*" "$XDG_DATA_DIRS" || echo "XDD_OK"'
kitty-aarch64-linux>     exit_status = 0
kitty-aarch64-linux>     pty = <kitty_tests.PTY object at 0xffffd8791940>
kitty-aarch64-linux>     self = <kitty_tests.shell_integration.ShellIntegrationWithKitten testMethod=test_fish_integration>
kitty-aarch64-linux>   File "/build/source/kitty/launcher/../../kitty_tests/__init__.py", line 404, in wait_till
kitty-aarch64-linux>     raise TimeoutError(f'Timed out: {msg}. Screen contents: \n {repr(self.screen_contents())}')
kitty-aarch64-linux>     end_time = 119580.963639623
kitty-aarch64-linux>     msg = 'pty.callbacks.last_cmd_cmdline=\'\' != \'string match -q -- "*/build/source/shell-integration*" "$XDG_DATA_DIRS" || echo "XDD_OK"\''
kitty-aarch64-linux>     q = <function ShellIntegration.assert_command.<locals>.<lambda> at 0xfffff4595ee0>
kitty-aarch64-linux>     self = <kitty_tests.PTY object at 0xffffd8791940>
kitty-aarch64-linux>     timeout = 10
kitty-aarch64-linux>     timeout_msg = <function ShellIntegration.assert_command.<locals>.<lambda> at 0xffffd883f920>
kitty-aarch64-linux> TimeoutError: Timed out: pty.callbacks.last_cmd_cmdline='' != 'string match -q -- "*/build/source/shell-integration*" "$XDG_DATA_DIRS" || echo "XDD_OK"'. Screen contents: 
kitty-aarch64-linux>  'left>string match -q -- "*/build/source/shell-integration*" "$XDG_DATA_DIRS" || echo "XDD_OK"                                                                                 <right\nleft>                                                                                                                                                                         <right'
```
