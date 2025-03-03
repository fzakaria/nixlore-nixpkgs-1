From: "bow" <bow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ruby-lsp: fails to run on x86_64-linux
Date: Mon, 03 Mar 2025 06:19:02 +0000
Message-ID: <386606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386606
X-GitHub-Login: bow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The [`ruby-lsp` package](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/top-level/ruby-packages.nix#L3445) has a runtime error that prevents it from being run.

It depends on [`prism`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/top-level/ruby-packages.nix#L3446), which is a native ruby gem and complains that it can not find the correct `prism` version:
```
/nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems/specification.rb:1417:in `rescue in block in activate_dependencies': Could not find 'prism' (>= 0.22.0, < 0.25) among 90 total gem(s) (Gem::MissingSpecError)
Checked in 'GEM_PATH=/nix/store/9pipnpnsz3xvbqf5l8h0vfcb22hfw4s0-ruby3.3-ruby-lsp-0.15.0/lib/ruby/gems/3.3.0:/nix/store/da82d480ad9jypc7hngzcy4ki2bsznc9-ruby3.3-language_server-protocol-3.17.0.3/lib/ruby/gems/3.3.0:/nix/store/hk1d300i73p5wlcq4r7xjb0lxzx6b0j2-ruby3.3-prism-1.3.0/lib/ruby/gems/3.3.0:/nix/store/l9lz7h53y17jcw9ywl9rcfxcazhbp0vw-ruby3.3-sorbet-runtime-0.5.11319/lib/ruby/gems/3.3.0:/nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/gems/3.3.0:/home/bow/.local/share/gem/ruby/3.3.0' at: /nix/store/9pipnpnsz3xvbqf5l8h0vfcb22hfw4s0-ruby3.3-ruby-lsp-0.15.0/lib/ruby/gems/3.3.0/specifications/ruby-lsp-0.15.0.gemspec, execute `gem env` for more information
        from /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems/specification.rb:1414:in `block in activate_dependencies'
        from /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems/specification.rb:1403:in `each'
        from /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems/specification.rb:1403:in `activate_dependencies'
        from /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems/specification.rb:1385:in `activate'
        from /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems.rb:280:in `block in activate_bin_path'
        from /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems.rb:279:in `synchronize'
        from /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems.rb:279:in `activate_bin_path'
        from /nix/store/9pipnpnsz3xvbqf5l8h0vfcb22hfw4s0-ruby3.3-ruby-lsp-0.15.0/bin/ruby-lsp:18:in `<main>'
/nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems/dependency.rb:303:in `to_specs': Could not find 'prism' (>= 0.22.0, < 0.25) - did find: [prism-1.3.0,prism-0.19.0] (Gem::MissingSpecVersionError)
Checked in 'GEM_PATH=/nix/store/9pipnpnsz3xvbqf5l8h0vfcb22hfw4s0-ruby3.3-ruby-lsp-0.15.0/lib/ruby/gems/3.3.0:/nix/store/da82d480ad9jypc7hngzcy4ki2bsznc9-ruby3.3-language_server-protocol-3.17.0.3/lib/ruby/gems/3.3.0:/nix/store/hk1d300i73p5wlcq4r7xjb0lxzx6b0j2-ruby3.3-prism-1.3.0/lib/ruby/gems/3.3.0:/nix/store/l9lz7h53y17jcw9ywl9rcfxcazhbp0vw-ruby3.3-sorbet-runtime-0.5.11319/lib/ruby/gems/3.3.0:/nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/gems/3.3.0:/home/bow/.local/share/gem/ruby/3.3.0' , execute `gem env` for more information
        from /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems/specification.rb:1415:in `block in activate_dependencies'
        from /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems/specification.rb:1403:in `each'
        from /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems/specification.rb:1403:in `activate_dependencies'
        from /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems/specification.rb:1385:in `activate'
        from /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems.rb:280:in `block in activate_bin_path'
        from /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems.rb:279:in `synchronize'
        from /nix/store/5p9309183rd8xayva62kzsbfil1wr4j2-ruby-3.3.6/lib/ruby/3.3.0/rubygems.rb:279:in `activate_bin_path'
        from /nix/store/9pipnpnsz3xvbqf5l8h0vfcb22hfw4s0-ruby3.3-ruby-lsp-0.15.0/bin/ruby-lsp:18:in `<main>'
```
### Steps to reproduce

You can reproduce the error above in several different ways:

1. By running `nix-shell --pure -p ruby-lsp` then running `ruby-lsp`
2. By using the following Nix flake and then running `nix develop .` (note the different ways of specifying `packages`, they both produce the same error).
```
{
  description = "Minimal Ruby env";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  outputs = {nixpkgs, ...}: {
    devShells."x86_64-linux".default = let
      pkgs = import nixpkgs {system = "x86_64-linux";};
    in
      pkgs.mkShell {
        packages = [pkgs.ruby-lsp];
        # packages = [(pkgs.ruby.withPackages (p: [p.ruby-lsp p.prism]))];
      };
  };
}
```
### Expected behaviour

`ruby-lsp` is supposed to run (no stacktrace / error)

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/kk06z197yla0cxpfmnciz5gvd1c6hhxl-nix-info
copying path '/nix/store/kk06z197yla0cxpfmnciz5gvd1c6hhxl-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.72-1-lts, Arch Linux, noversion, rolling`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.26.2`
 - nixpkgs: `/nix/store/r99szfzqglnfzng9q7y15qzjnwzlyipd-nixpkgs/nixpkgs`
```
### Notify maintainers

---
NixOS package search says this package has no maintainers :(.

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/386606
