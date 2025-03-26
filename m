From: "spk" <spk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby-lsp: fails to run on x86_64-linux
Date: Wed, 26 Mar 2025 08:53:19 +0000
Message-ID: <386606.c2753638331@nixpkgs.nixlore.dev>
In-Reply-To: <386606@nixpkgs.nixlore.dev>
References: <386606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386606#issuecomment-2753638331
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@spk](https://github.com/spk) Hmm..possibly. But I just tried it again, and the checksum does look different now, but it still ends up with the same error:
>
> ```
> ▶ nix-shell --pure -p ruby-lsp
> these 4 paths will be fetched (0.81 MiB download, 8.27 MiB unpacked):
>   /nix/store/da82d480ad9jypc7hngzcy4ki2bsznc9-ruby3.3-language_server-protocol-3.17.0.3
>   /nix/store/hk1d300i73p5wlcq4r7xjb0lxzx6b0j2-ruby3.3-prism-1.3.0
>   /nix/store/9pipnpnsz3xvbqf5l8h0vfcb22hfw4s0-ruby3.3-ruby-lsp-0.15.0
>   /nix/store/l9lz7h53y17jcw9ywl9rcfxcazhbp0vw-ruby3.3-sorbet-runtime-0.5.11319
> copying path '/nix/store/da82d480ad9jypc7hngzcy4ki2bsznc9-ruby3.3-language_server-protocol-3.17.0.3' from 'https://cache.nixos.org'...
> copying path '/nix/store/l9lz7h53y17jcw9ywl9rcfxcazhbp0vw-ruby3.3-sorbet-runtime-0.5.11319' from 'https://cache.nixos.org'...
> copying path '/nix/store/hk1d300i73p5wlcq4r7xjb0lxzx6b0j2-ruby3.3-prism-1.3.0' from 'https://cache.nixos.org'...
> copying path '/nix/store/9pipnpnsz3xvbqf5l8h0vfcb22hfw4s0-ruby3.3-ruby-lsp-0.15.0' from 'https://cache.nixos.org'...
> 
> [nix-shell:~]$ ruby-lsp
> /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems/specification.rb:1417:in `rescue in block in activate_dependencies': Could not find 'prism' (>= 0.22.0, < 0.25) among 90 total gem(s) (Gem::MissingSpecError)
> Checked in 'GEM_PATH=/nix/store/9pipnpnsz3xvbqf5l8h0vfcb22hfw4s0-ruby3.3-ruby-lsp-0.15.0/lib/ruby/gems/3.3.0:/nix/store/da82d480ad9jypc7hngzcy4ki2bsznc9-ruby3.3-language_server-protocol-3.17.0.3/lib/ruby/gems/3.3.0:/nix/store/hk1d300i73p5wlcq4r7xjb0lxzx6b0j2-ruby3.3-prism-1.3.0/lib/ruby/gems/3.3.0:/nix/store/l9lz7h53y17jcw9ywl9rcfxcazhbp0vw-ruby3.3-sorbet-runtime-0.5.11319/lib/ruby/gems/3.3.0:/nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/gems/3.3.0:/home/bow/.local/share/gem/ruby/3.3.0' at: /nix/store/9pipnpnsz3xvbqf5l8h0vfcb22hfw4s0-ruby3.3-ruby-lsp-0.15.0/lib/ruby/gems/3.3.0/specifications/ruby-lsp-0.15.0.gemspec, execute `gem env` for more information
>         from /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems/specification.rb:1414:in `block in activate_dependencies'
>         from /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems/specification.rb:1403:in `each'
>         from /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems/specification.rb:1403:in `activate_dependencies'
>         from /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems/specification.rb:1385:in `activate'
>         from /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems.rb:280:in `block in activate_bin_path'
>         from /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems.rb:279:in `synchronize'
>         from /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems.rb:279:in `activate_bin_path'
>         from /nix/store/9pipnpnsz3xvbqf5l8h0vfcb22hfw4s0-ruby3.3-ruby-lsp-0.15.0/bin/ruby-lsp:18:in `<main>'
> /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems/dependency.rb:303:in `to_specs': Could not find 'prism' (>= 0.22.0, < 0.25) - did find: [prism-1.3.0,prism-0.19.0] (Gem::MissingSpecVersionError)
> Checked in 'GEM_PATH=/nix/store/9pipnpnsz3xvbqf5l8h0vfcb22hfw4s0-ruby3.3-ruby-lsp-0.15.0/lib/ruby/gems/3.3.0:/nix/store/da82d480ad9jypc7hngzcy4ki2bsznc9-ruby3.3-language_server-protocol-3.17.0.3/lib/ruby/gems/3.3.0:/nix/store/hk1d300i73p5wlcq4r7xjb0lxzx6b0j2-ruby3.3-prism-1.3.0/lib/ruby/gems/3.3.0:/nix/store/l9lz7h53y17jcw9ywl9rcfxcazhbp0vw-ruby3.3-sorbet-runtime-0.5.11319/lib/ruby/gems/3.3.0:/nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/gems/3.3.0:/home/bow/.local/share/gem/ruby/3.3.0' , execute `gem env` for more information
>         from /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems/specification.rb:1415:in `block in activate_dependencies'
>         from /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems/specification.rb:1403:in `each'
>         from /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems/specification.rb:1403:in `activate_dependencies'
>         from /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems/specification.rb:1385:in `activate'
>         from /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems.rb:280:in `block in activate_bin_path'
>         from /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems.rb:279:in `synchronize'
>         from /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems.rb:279:in `activate_bin_path'
>         from /nix/store/9pipnpnsz3xvbqf5l8h0vfcb22hfw4s0-ruby3.3-ruby-lsp-0.15.0/bin/ruby-lsp:18:in `<main>'
> ```
If you are on unstable as you can see on the branch the fix is not yet included https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/top-level/ruby-packages.nix#L3445

Since the stacktrace still include `>   /nix/store/9pipnpnsz3xvbqf5l8h0vfcb22hfw4s0-ruby3.3-ruby-lsp-0.15.0` I guess you have to wait for the update there which can take days.
