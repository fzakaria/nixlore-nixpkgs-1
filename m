From: "andresgongora" <andresgongora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bambu-studio: failed to install network library
Date: Tue, 15 Apr 2025 06:00:45 +0000
Message-ID: <391622.c2803901087@nixpkgs.nixlore.dev>
In-Reply-To: <391622@nixpkgs.nixlore.dev>
References: <391622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391622#issuecomment-2803901087
X-GitHub-Login: andresgongora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope this info helps in some manner. I've not been able to fix it locally, not even with the overlay, but I've made some observations.

- Deleting `~/.config/BambuStudio/plugins/libbambu_networking.so` lets BambuStudio open without crashing. However, immediately after opening, it will re-download the plugin and crash. The hash of the plugin it downloads on my machine is

        sha256sum ~/.config/BambuStudio/plugins/libbambu_networking.so   
        95a7e04aa833f1ae8889dd2d0631aaa5cb755748ff6ed70eabacc0dc22656b3f`

- Using the overlay suggested by @taciturnaxolotl, combined with a thorough cleanup like suggested by hokiewv in the discourse, let's BambuStudio open and run _normally_. ~However, as soon as I log in into my account, I get the same core dump message.~ This is a good temporary solution. **Update:** This worked! But requires recompilation, which can be slow (1H on my slow machine). My config is here: https://discourse.nixos.org/t/bambu-studio-any-working-method/62272/14
To cleanup:

       rm -rf ~/.cache/bambu-studio
       rm -rf ~/.local/share/bambu-studio
       rm -rf ~/.config/BambuStudio


- `orca-slicer` works just well, and I can access my printer and my user configurations from the cloud (I can log in and send prints over the internet).
- The error message always looks something like:

        loading network module at ~/.config/BambuStudio/plugins/libbambu_networking.so
        after dlopen, network_module is 0x896f5d0
        free(): invalid pointer
        Aborted (core dumped)
