From: "nvimtor" <nvimtor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.aider-nvim: init at 2023-10-22
Date: Mon, 23 Sep 2024 15:32:45 +0000
Message-ID: <340370.c2368656168@nixpkgs.nixlore.dev>
In-Reply-To: <340370@nixpkgs.nixlore.dev>
References: <340370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340370#issuecomment-2368656168
X-GitHub-Login: nvimtor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PerchunPak 

Thanks. I've hit a roadblock. Given this example flake:

```nix
{
  description = "A simple flake with a custom Neovim build";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

		vitorpkgs.url = "github:nvimtor/nixpkgs/aider-nvim";

    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, vitorpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        customNeovim = pkgs.neovim.override {
          configure = {
            packages.myVimPackage = with vitorpkgs.legacyPackages.${system}.vimPlugins; {
              start = [
								aider-nvim
                # Add more plugins here
              ];
            };
          };
        };
      in
      {
        packages.default = customNeovim;
      }
    );
}
```

I get

```
error: builder for '/nix/store/9l8ccbjdralcjy6g3ipqf622c925ammi-aider-chat-0.54.0.drv' failed with exit code 1;
       last 30 log lines:
       >                 if self.input.closed:
       >                     f.set_exception(EOFError)
       >
       >         # Enter raw mode, attach input and attach WINCH event handler.
       >         with self.input.raw_mode(), self.input.attach(
       >             read_from_input_in_context
       >         ), attach_winch_signal_handler(self._on_resize):
       >             # Draw UI.
       >             self._request_absolute_cursor_position()
       >             self._redraw()
       >             self._start_auto_refresh_task()
       >
       >             self.create_background_task(self._poll_output_size())
       >
       >             # Wait for UI to finish.
       >             try:
       > >               result = await f
       > E               EOFError
       >
       > /nix/store/fihchiss2fi8mamqwsfvjpsys2vqqa85-python3.11-prompt-toolkit-3.0.47/lib/python3.11/site-packages/prompt_toolkit/application/application.py:746: EOFError
       > ----------------------------- Captured stdout call -----------------------------
       > Run pip install? (Y)es/(N)o [Yes]:                                   Run pip install? (Y)es/(N)o [Yes]:
       > =========================== short test summary info ============================
       > FAILED tests/basic/test_main.py::TestMain::test_env_file_flag_sets_automatic_variable - EOFError
       > FAILED tests/basic/test_main.py::TestMain::test_false_vals_in_env_file - EOFError
       > FAILED tests/basic/test_main.py::TestMain::test_light_mode_sets_code_theme - EOFError
       > FAILED tests/basic/test_main.py::TestMain::test_main_with_empty_dir_no_files_on_command - EOFError
       > FAILED tests/basic/test_main.py::TestMain::test_true_vals_in_env_file - EOFError
       > FAILED tests/basic/test_main.py::TestMain::test_verbose_mode_lists_env_vars - EOFError
       > ================= 6 failed, 167 passed, 8 deselected in 17.63s =================
       For full logs, run 'nix log /nix/store/9l8ccbjdralcjy6g3ipqf622c925ammi-aider-chat-0.54.0.drv'.
error: 1 dependencies of derivation '/nix/store/1kgbb5r5q3aiwcqm1imyczda4qpwx3vl-vimplugin-aider.nvim-2023-10-22.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yw0rzl96vq0h2pfl47zsll09wk1pd5fw-neovim-0.10.1.drv' failed to build
```

I'm not really sure what to do. I can build `aider-chat` just fine by running `nix-shell -p aider-chat`.

Any ideas?
