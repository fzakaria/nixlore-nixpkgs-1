From: "bow" <bow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby-lsp: fails to run on x86_64-linux
Date: Fri, 28 Mar 2025 05:57:02 +0000
Message-ID: <386606.c2760282066@nixpkgs.nixlore.dev>
In-Reply-To: <386606@nixpkgs.nixlore.dev>
References: <386606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386606#issuecomment-2760282066
X-GitHub-Login: bow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah! Thanks @spk ~ I mistakenly thought that `unstable` is just trailing behind `master` very closely. Sorry for this.

I did then try to point to the current `master`, using this minimal `flake.nix`:
```nix
{
  description = "Minimal flake for testing ruby-lsp";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/cd13997b852aeb6adf04ef63d13db8aa2822e50a";
  };

  outputs = {
    nixpkgs,
    ...
  }:
    let
      supportedSystems = [ "x86_64-linux" ];
      forEachSupportedSystem = f: nixpkgs.lib.genAttrs supportedSystems (system: f {
        pkgs = import nixpkgs { inherit system; };
      });
    in {
      devShells = forEachSupportedSystem ({ pkgs }: {
        default = pkgs.mkShell {
          packages = with pkgs; [ruby-lsp];
        };
      });
    };
}
```
I went into the shell and executed `ruby-lsp`, the previous error is gone, but there is a new error:
```
▶ ruby-lsp
Ruby LSP> Skipping lockfile copies because there's no top level bundle
Ruby LSP> Running bundle install for the composed bundle. This may take a while...
Ruby LSP> Command: (/nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/bin/ruby /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/bin/bundle check || /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/bin/ruby /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/bin/bundle install) 1>&2
Bundler can't satisfy your Gemfile's dependencies.
Install missing gems with `bundle install`.
Fetching gem metadata from https://rubygems.org/..........
Resolving dependencies...
Fetching date 3.4.1
Fetching stringio 3.1.6
Fetching prettyprint 0.2.0
Fetching io-console 0.8.0
Fetching language_server-protocol 3.17.0.4
Fetching logger 1.7.0
Fetching prism 1.4.0
Fetching sorbet-runtime 0.5.11965
Installing prettyprint 0.2.0
Installing stringio 3.1.6 with native extensions
Installing io-console 0.8.0 with native extensions
Installing date 3.4.1 with native extensions
Installing language_server-protocol 3.17.0.4
Fetching pp 0.6.2
Installing logger 1.7.0
Fetching rbs 3.9.1
Installing sorbet-runtime 0.5.11965
Installing pp 0.6.2
Installing prism 1.4.0 with native extensions
Installing rbs 3.9.1 with native extensions
Fetching reline 0.6.0
Installing reline 0.6.0
Fetching psych 5.2.3
Installing psych 5.2.3 with native extensions
Fetching rdoc 6.13.0
Installing rdoc 6.13.0
Fetching irb 1.15.1
Installing irb 1.15.1
Fetching debug 1.10.0
Installing debug 1.10.0 with native extensions
Bundle complete! 2 Gemfile dependencies, 17 gems now installed.
Use `bundle info [gemname]` to see where a bundled gem is installed.
/nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/3.3.0/yaml.rb:3: warning: It seems your ruby installation is missing psych (for YAML output).
To eliminate this warning, please install libyaml and reinstall your ruby.
/nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/3.3.0/bundled_gems.rb:69:in `require': libyaml-0.so.2: cannot open shared object file: No such file or directory - /home/bow/.local/share/gem/ruby/3.3.0/gems/psych-5.2.3/lib/psych.so (LoadError)
        from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/3.3.0/bundled_gems.rb:69:in `block (2 levels) in replace_require'
        from /home/bow/.local/share/gem/ruby/3.3.0/gems/psych-5.2.3/lib/psych.rb:15:in `<top (required)>'
        from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/3.3.0/bundled_gems.rb:69:in `require'
        from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/3.3.0/bundled_gems.rb:69:in `block (2 levels) in replace_require'
        from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/3.3.0/yaml.rb:4:in `<top (required)>'
        from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/3.3.0/bundled_gems.rb:69:in `require'
        from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/3.3.0/bundled_gems.rb:69:in `block (2 levels) in replace_require'
        from /nix/store/rkjkx0dd5pjxnslssykypddi5grwjhaq-ruby3.3-rbs-3.9.0/lib/ruby/gems/3.3.0/gems/rbs-3.9.0/lib/rbs/collection.rb:3:in `<top (required)>'
        from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/3.3.0/bundled_gems.rb:69:in `require'
        from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/3.3.0/bundled_gems.rb:69:in `block (2 levels) in replace_require'
        from /nix/store/rkjkx0dd5pjxnslssykypddi5grwjhaq-ruby3.3-rbs-3.9.0/lib/ruby/gems/3.3.0/gems/rbs-3.9.0/lib/rbs.rb:58:in `<top (required)>'
        from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/3.3.0/bundled_gems.rb:69:in `require'
        from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/3.3.0/bundled_gems.rb:69:in `block (2 levels) in replace_require'
        from /nix/store/jz0gfhkj10797j0pqlgmvgckr5b6lbvc-ruby3.3-ruby-lsp-0.23.12/lib/ruby/gems/3.3.0/gems/ruby-lsp-0.23.12/lib/ruby_lsp/internal.rb:23:in `<top (required)>'
        from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/3.3.0/bundled_gems.rb:69:in `require'
        from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/3.3.0/bundled_gems.rb:69:in `block (2 levels) in replace_require'
        from /nix/store/jz0gfhkj10797j0pqlgmvgckr5b6lbvc-ruby3.3-ruby-lsp-0.23.12/lib/ruby/gems/3.3.0/gems/ruby-lsp-0.23.12/exe/ruby-lsp:94:in `<top (required)>'
        from /nix/store/jz0gfhkj10797j0pqlgmvgckr5b6lbvc-ruby3.3-ruby-lsp-0.23.12/bin/ruby-lsp:18:in `load'
        from /nix/store/jz0gfhkj10797j0pqlgmvgckr5b6lbvc-ruby3.3-ruby-lsp-0.23.12/bin/ruby-lsp:18:in `<top (required)>'
        from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/3.3.0/bundler/cli/exec.rb:58:in `load'
        from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/3.3.0/bundler/cli/exec.rb:58:in `kernel_load'
        from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/3.3.0/bundler/cli/exec.rb:23:in `run'
        from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/3.3.0/bundler/cli.rb:455:in `exec'
        from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor/command.rb:28:in `run'
        from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor/invocation.rb:127:in `invoke_command'
        from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor.rb:527:in `dispatch'
        from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/3.3.0/bundler/cli.rb:35:in `dispatch'
        from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/3.3.0/bundler/vendor/thor/lib/thor/base.rb:584:in `start'
        from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/3.3.0/bundler/cli.rb:29:in `start'
        from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/exe/bundle:28:in `block in <top (required)>'
        from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/3.3.0/bundler/friendly_errors.rb:117:in `with_friendly_errors'
        from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/exe/bundle:20:in `<top (required)>'
        from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/bin/bundle:25:in `load'
        from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/bin/bundle:25:in `<main>'
```
What I also don't understand:
* Why is bundle still run? Does this mean it's not detecting that these dependencies are already available in `/nix`?
* Why does it still install things in my home directory? `GEM_PATH` points only to directories under `/nix`:
```
▶ env | grep GEM
GEM_PATH=/nix/store/jz0gfhkj10797j0pqlgmvgckr5b6lbvc-ruby3.3-ruby-lsp-0.23.12/lib/ruby/gems/3.3.0:/nix/store/bxpsh65lfzaj9qzrnqbanfnj15dbq357-ruby3.3-language_server-protocol-3.17.0.3/lib/ruby/gems/3.3.0:/nix/store/18l9k7igda2p73wv3ddvfx2aig9csq7b-ruby3.3-prism-1.3.0/lib/ruby/gems/3.3.0:/nix/store/rkjkx0dd5pjxnslssykypddi5grwjhaq-ruby3.3-rbs-3.9.0/lib/ruby/gems/3.3.0:/nix/store/3jn0b8sbj8f643hv69lsq344qvf7kgq4-ruby3.3-logger-1.6.5/lib/ruby/gems/3.3.0:/nix/store/i0l1vaf46ild4v0vz9smyqrbpxvz3ngl-ruby3.3-sorbet-runtime-0.5.11319/lib/ruby/gems/3.3.0
```
Pointers appreciated 🙏 ~
