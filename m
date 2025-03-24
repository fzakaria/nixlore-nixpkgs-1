From: "bow" <bow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby-lsp: fails to run on x86_64-linux
Date: Mon, 24 Mar 2025 08:06:33 +0000
Message-ID: <386606.c2747232653@nixpkgs.nixlore.dev>
In-Reply-To: <386606@nixpkgs.nixlore.dev>
References: <386606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386606#issuecomment-2747232653
X-GitHub-Login: bow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch, actually ~ scratch that. I was mistaken earlier, not using `ruby-lsp` from the Nix store when testing if the bug was gone. Sorry for this.

I am still seeing the error:
```
[nix-shell:~]$ ruby-lsp
/nix/store/8ry3p8gy8i8dszplgpvj6gnqb37sl73y-ruby-3.3.6/lib/ruby/3.3.0/rubygems/specification.rb:1417:in `rescue in block in activate_dependencies': Could not find 'prism' (>= 0.22.0, < 0.25) among 90 total gem(s) (Gem::MissingSpecError)
Checked in 'GEM_PATH=/nix/store/1l9nga5sxjlf4gjzycvxqk5cbcg44vq3-ruby3.3-ruby-lsp-0.15.0/lib/ruby/gems/3.3.0:/nix/store/zxhvdlsx9ww303gl11fir69bb47q53nz-ruby3.3-language_server-protocol-3.17.0.3/lib/ruby/gems/3.3.0:/nix/store/gr39csw2ii3p3qiia6xnc5cwxyb7x70b-ruby3.3-prism-1.3.0/lib/ruby/gems/3.3.0:/nix/store/cvpna7753mzplg3h1svv1rmy4y0b82rd-ruby3.3-sorbet-runtime-0.5.11319/lib/ruby/gems/3.3.0:/nix/store/8ry3p8gy8i8dszplgpvj6gnqb37sl73y-ruby-3.3.6/lib/ruby/gems/3.3.0:/home/wiar/.local/share/gem/ruby/3.3.0' at: /nix/store/1l9nga5sxjlf4gjzycvxqk5cbcg44vq3-ruby3.3-ruby-lsp-0.15.0/lib/ruby/gems/3.3.0/specifications/ruby-lsp-0.15.0.gemspec, execute `gem env` for more information
        from /nix/store/8ry3p8gy8i8dszplgpvj6gnqb37sl73y-ruby-3.3.6/lib/ruby/3.3.0/rubygems/specification.rb:1414:in `block in activate_dependencies'
        from /nix/store/8ry3p8gy8i8dszplgpvj6gnqb37sl73y-ruby-3.3.6/lib/ruby/3.3.0/rubygems/specification.rb:1403:in `each'
        from /nix/store/8ry3p8gy8i8dszplgpvj6gnqb37sl73y-ruby-3.3.6/lib/ruby/3.3.0/rubygems/specification.rb:1403:in `activate_dependencies'
        from /nix/store/8ry3p8gy8i8dszplgpvj6gnqb37sl73y-ruby-3.3.6/lib/ruby/3.3.0/rubygems/specification.rb:1385:in `activate'
        from /nix/store/8ry3p8gy8i8dszplgpvj6gnqb37sl73y-ruby-3.3.6/lib/ruby/3.3.0/rubygems.rb:280:in `block in activate_bin_path'
        from /nix/store/8ry3p8gy8i8dszplgpvj6gnqb37sl73y-ruby-3.3.6/lib/ruby/3.3.0/rubygems.rb:279:in `synchronize'
        from /nix/store/8ry3p8gy8i8dszplgpvj6gnqb37sl73y-ruby-3.3.6/lib/ruby/3.3.0/rubygems.rb:279:in `activate_bin_path'
        from /nix/store/1l9nga5sxjlf4gjzycvxqk5cbcg44vq3-ruby3.3-ruby-lsp-0.15.0/bin/ruby-lsp:18:in `<main>'
/nix/store/8ry3p8gy8i8dszplgpvj6gnqb37sl73y-ruby-3.3.6/lib/ruby/3.3.0/rubygems/dependency.rb:303:in `to_specs': Could not find 'prism' (>= 0.22.0, < 0.25) - did find: [prism-1.3.0,prism-0.19.0] (Gem::MissingSpecVersionError)
Checked in 'GEM_PATH=/nix/store/1l9nga5sxjlf4gjzycvxqk5cbcg44vq3-ruby3.3-ruby-lsp-0.15.0/lib/ruby/gems/3.3.0:/nix/store/zxhvdlsx9ww303gl11fir69bb47q53nz-ruby3.3-language_server-protocol-3.17.0.3/lib/ruby/gems/3.3.0:/nix/store/gr39csw2ii3p3qiia6xnc5cwxyb7x70b-ruby3.3-prism-1.3.0/lib/ruby/gems/3.3.0:/nix/store/cvpna7753mzplg3h1svv1rmy4y0b82rd-ruby3.3-sorbet-runtime-0.5.11319/lib/ruby/gems/3.3.0:/nix/store/8ry3p8gy8i8dszplgpvj6gnqb37sl73y-ruby-3.3.6/lib/ruby/gems/3.3.0:/home/wiar/.local/share/gem/ruby/3.3.0' , execute `gem env` for more information
        from /nix/store/8ry3p8gy8i8dszplgpvj6gnqb37sl73y-ruby-3.3.6/lib/ruby/3.3.0/rubygems/specification.rb:1415:in `block in activate_dependencies'
        from /nix/store/8ry3p8gy8i8dszplgpvj6gnqb37sl73y-ruby-3.3.6/lib/ruby/3.3.0/rubygems/specification.rb:1403:in `each'
        from /nix/store/8ry3p8gy8i8dszplgpvj6gnqb37sl73y-ruby-3.3.6/lib/ruby/3.3.0/rubygems/specification.rb:1403:in `activate_dependencies'
        from /nix/store/8ry3p8gy8i8dszplgpvj6gnqb37sl73y-ruby-3.3.6/lib/ruby/3.3.0/rubygems/specification.rb:1385:in `activate'
        from /nix/store/8ry3p8gy8i8dszplgpvj6gnqb37sl73y-ruby-3.3.6/lib/ruby/3.3.0/rubygems.rb:280:in `block in activate_bin_path'
        from /nix/store/8ry3p8gy8i8dszplgpvj6gnqb37sl73y-ruby-3.3.6/lib/ruby/3.3.0/rubygems.rb:279:in `synchronize'
        from /nix/store/8ry3p8gy8i8dszplgpvj6gnqb37sl73y-ruby-3.3.6/lib/ruby/3.3.0/rubygems.rb:279:in `activate_bin_path'
        from /nix/store/1l9nga5sxjlf4gjzycvxqk5cbcg44vq3-ruby3.3-ruby-lsp-0.15.0/bin/ruby-lsp:18:in `<main>'
```
Would you mind if we re-open this @spk @SuperSandro2000?
