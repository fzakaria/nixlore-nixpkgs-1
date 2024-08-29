From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: darwin-fix
Date: Thu, 29 Aug 2024 08:42:10 +0000
Message-ID: <338033.rc1735813620@nixpkgs.nixlore.dev>
In-Reply-To: <338033.rc1735777253@nixpkgs.nixlore.dev>
References: <338033@nixpkgs.nixlore.dev> <338033.rc1735777253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338033#discussion_r1735813620
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -132,6 +131,11 @@ buildPythonApplication rec {
>      '';
>    in ''
>      runHook preBuild
> +
> +    # Add the font by hand because fontconfig does not finds it in darwin
> +    mkdir ./fonts/
> +    cp "${(nerdfonts.override {fonts = ["NerdFontsSymbolsOnly"];})}/share/fonts/truetype/NerdFonts/SymbolsNerdFontMono-Regular.ttf" ./fonts/

I was able to reproduce this error on a Mac and fix it using this PR, however, the build still failed due to a failing test:
```
kitty> test_utf_8_strndup (kitty_tests.glfw.TestGLFW.test_utf_8_strndup) ... skipped 'Skipping test on macOS because glfw-cocoa.so is not built with backend_utils'
kitty> ======================================================================
kitty> ERROR: test_zsh_integration (kitty_tests.shell_integration.ShellIntegration.test_zsh_integration)
kitty> ----------------------------------------------------------------------
kitty> Traceback (most recent call last):
kitty>   File "/private/tmp/nix-build-kitty-0.36.1.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/shell_integration.py", line 120, in test_zsh_integration
kitty>     pty.wait_till(lambda: pty.screen_contents() == q)
kitty>     ps1 = 'left>'
kitty>     pty = <kitty_tests.PTY object at 0x1067eeb40>
kitty>     q = 'left>                                                                     <right'
kitty>     rps1 = '<right'
kitty>     self = <kitty_tests.shell_integration.ShellIntegration testMethod=test_zsh_integration>
kitty>   File "/private/tmp/nix-build-kitty-0.36.1.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/__init__.py", line 397, in wait_till
kitty>     raise TimeoutError(f'Timed out: {msg}. Screen contents: \n {repr(self.screen_contents())}')
kitty>     end_time = 74605.662821416
kitty>     msg = 'The condition was not met'
kitty>     q = <function ShellIntegration.test_zsh_integration.<locals>.<lambda> at 0x10a200fe0>
kitty>     self = <kitty_tests.PTY object at 0x1067eeb40>
kitty>     timeout = 10
kitty>     timeout_msg = None
kitty> TimeoutError: Timed out: The condition was not met. Screen contents:
kitty>  "gpg-connect-agent: failed to create temporary file '/private/tmp/nix-build-kitty\n-0.36.1.drv-0/tmpls334ag9/.gnupg/.#lk0x0000600003200380.iridium.83077': No such \nfile or directory\ngpg-connect-agent: can't connect to the gpg-agent: No such file or directory\ngpg-connect-agent: error sending standard options: No agent running\nleft>                                                                     <right"
kitty> ======================================================================
kitty> ERROR: test_zsh_integration (kitty_tests.shell_integration.ShellIntegrationWithKitten.test_zsh_integration)
kitty> ----------------------------------------------------------------------
kitty> Traceback (most recent call last):
kitty>   File "/private/tmp/nix-build-kitty-0.36.1.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/shell_integration.py", line 120, in test_zsh_integration
kitty>     pty.wait_till(lambda: pty.screen_contents() == q)
kitty>     ps1 = 'left>'
kitty>     pty = <kitty_tests.PTY object at 0x10a507470>
kitty>     q = 'left>                                                                     <right'
kitty>     rps1 = '<right'
kitty>     self = <kitty_tests.shell_integration.ShellIntegrationWithKitten testMethod=test_zsh_integration>
kitty>   File "/private/tmp/nix-build-kitty-0.36.1.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/__init__.py", line 397, in wait_till
kitty>     raise TimeoutError(f'Timed out: {msg}. Screen contents: \n {repr(self.screen_contents())}')
kitty>     end_time = 74615.868298291
kitty>     msg = 'The condition was not met'
kitty>     q = <function ShellIntegration.test_zsh_integration.<locals>.<lambda> at 0x10a202e80>
kitty>     self = <kitty_tests.PTY object at 0x10a507470>
kitty>     timeout = 10
kitty>     timeout_msg = None
kitty> TimeoutError: Timed out: The condition was not met. Screen contents:
kitty>  "gpg-connect-agent: failed to create temporary file '/private/tmp/nix-build-kitty\n-0.36.1.drv-0/tmptzg42dt4/.gnupg/.#lk0x0000600003e204c0.iridium.83092': No such \nfile or directory\ngpg-connect-agent: can't connect to the gpg-agent: No such file or directory\ngpg-connect-agent: error sending standard options: No agent running\nleft>                                                                     <right"
kitty> ======================================================================
kitty> FAIL: test_ssh_leading_data (kitty_tests.ssh.SSHKitten.test_ssh_leading_data) (sh='zsh')
kitty> ----------------------------------------------------------------------
kitty> Traceback (most recent call last):
kitty>   File "/private/tmp/nix-build-kitty-0.36.1.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/ssh.py", line 167, in test_ssh_leading_data
kitty>     self.ae(pty.screen_contents(), 'UNTAR_DONE\nld:before_tarfile')
kitty>     pty = <kitty_tests.PTY object at 0x10a4a39e0>
kitty>     script = 'echo "ld:$leading_data"; exit 0'
kitty>     self = <kitty_tests.ssh.SSHKitten testMethod=test_ssh_leading_data>
kitty>     sh = 'zsh'
kitty>     tdir = '/private/tmp/nix-build-kitty-0.36.1.drv-0/tmprdnml_s6'
kitty> AssertionError: "gpg-connect-agent: failed to create temp[315 chars]file" != 'UNTAR_DONE\nld:before_tarfile'
kitty> - gpg-connect-agent: failed to create temporary file '/private/tmp/nix-build-kitty
kitty> - -0.36.1.drv-0/tmprdnml_s6/.gnupg/.#lk0x0000600002e1c500.iridium.81739': No such
kitty> - file or directory
kitty> - gpg-connect-agent: can't connect to the gpg-agent: No such file or directory
kitty> - gpg-connect-agent: error sending standard options: No agent running
kitty>   UNTAR_DONE
kitty>   ld:before_tarfile
kitty> ----------------------------------------------------------------------
kitty> Ran 131 tests in 35.226s
kitty> FAILED (failures=1, errors=2, skipped=3)
```
