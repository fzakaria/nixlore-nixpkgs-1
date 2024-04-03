From: "sabo" <sabo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ruby package PDK only built for x86_64-linux
Date: Wed, 03 Apr 2024 15:11:50 +0000
Message-ID: <301266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301266
X-GitHub-Login: sabo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm using nix-darwin on Mac OS. Installing the [PDK package](https://github.com/NixOS/nixpkgs/tree/nixos-23.11/pkgs/by-name/pd/pdk) works, but running it afterwards throws the following error:
```console
/nix/store/lq82zm72hm2irpvs39kvxvgvi5jwfffj-bundler-2.5.6/lib/ruby/gems/3.1.0/gems/bundler-2.5.6/lib/bundler/definition.rb:456:in `validate_platforms!': Your bundle only supports platforms ["x86_64-linux"] but your local platform is arm64-darwin-22. Add the current platform to the lockfile with (Bundler::ProductionError)
`bundle lock --add-platform arm64-darwin-22` and try again.
	from /nix/store/lq82zm72hm2irpvs39kvxvgvi5jwfffj-bundler-2.5.6/lib/ruby/gems/3.1.0/gems/bundler-2.5.6/lib/bundler/definition.rb:425:in `validate_runtime!'
	from /nix/store/lq82zm72hm2irpvs39kvxvgvi5jwfffj-bundler-2.5.6/lib/ruby/gems/3.1.0/gems/bundler-2.5.6/lib/bundler.rb:156:in `setup'
	from /nix/store/22dnm7nmh0nbsmm7agjfbl21j0d067sg-pdk-3.0.1/bin/.pdk-wrapped:33:in `<main>'
```### Steps To Reproduce
Steps to reproduce the behavior:
1. Install pdk from nixpkgs on macOS
2. Run `pdk`

### Expected behavior
The command `pdk` should run without error

### Additional context
Building the package locally, and changing this line
https://github.com/NixOS/nixpkgs/blob/219951b495fc2eac67b1456824cc1ec1fd2ee659/pkgs/by-name/pd/pdk/Gemfile.lock#L60-L61

to say `ruby` instead of x86_64-linux results in a package with a functional `pdk` command.

Apologies for any missing info or incorrect terminology, I'm new to nix.

### Notify maintainers
@NetaliDev

### Metadata
```console
sablosky@oibri> nix shell  nixpkgs#nix-info
sablosky@oibri> nix-info -m 
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.4.0, macOS 14.4.1`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `not found`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301266
