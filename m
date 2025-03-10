From: "TheToddLuci0" <TheToddLuci0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: metasploit-framework: msfdb init fails with 'cannot load such file -- rspec/core'
Date: Mon, 10 Mar 2025 21:55:50 +0000
Message-ID: <388825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388825
X-GitHub-Login: TheToddLuci0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Attempting to init the metasploit database with postgresql fails. The database connection is established, however it fails to run `bundle exec rake db:migrate`. Of particular note, msfdb swallows this error and prints a "success" message when run without `--debug`, however attempting to use the database will result in a relations missing error.

### Steps to reproduce

- Install msf from unstable
- Install postgres using `services.postgresql.enable = true;`
- configure authentication for the database
  - In my case, I'm using the default `peer`, and `services.postgresql.ensureUsers`
- run `msfdb init` or `msfdb reinit`

### Expected behaviour

Database schema propperly applied

### Screenshots

_No response_

### Relevant log output
```console
> msfdb reinit --debug --connection-string postgres:///postgres
Using database port 5432 found in /home/notroot/.msf4/database.yml
[?] Would you like to delete your existing data and configurations? []: yes
Running the 'reinit' command for the database:
MSF web service is no longer running
Creating initial database schema
run_cmd: cmd=bundle exec rake db:migrate, input=, env={}
'bundle exec rake db:migrate' returned 1
Overriding user environment variable 'OPENSSL_CONF' to enable legacy functions.
rake aborted!
NoMethodError: undefined method `without' for an instance of Bundler::Settings (NoMethodError)
Did you mean?  with_options
/nix/store/0jwccgcql6ms174v8kyhrzdg2wp9adfw-metasploit-framework-6.4.43/share/msf/Rakefile:19:in `rescue in <top (required)>'
/nix/store/0jwccgcql6ms174v8kyhrzdg2wp9adfw-metasploit-framework-6.4.43/share/msf/Rakefile:13:in `<top (required)>'
/nix/store/9frhfchpd5lhc3cav0vgk0hkzf9xzf50-metasploit-bundler-env/lib/ruby/gems/3.3.0/gems/rake-13.2.1/exe/rake:27:in `<top (required)>'
/nix/store/s2ms874d5hdxbk1szzfgk3i737i95l3v-bundler-2.5.22/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/lib/bundler/cli/exec.rb:58:in `load'
/nix/store/s2ms874d5hdxbk1szzfgk3i737i95l3v-bundler-2.5.22/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/lib/bundler/cli/exec.rb:58:in `kernel_load'
/nix/store/s2ms874d5hdxbk1szzfgk3i737i95l3v-bundler-2.5.22/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/lib/bundler/cli/exec.rb:23:in `run'
/nix/store/s2ms874d5hdxbk1szzfgk3i737i95l3v-bundler-2.5.22/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/lib/bundler/cli.rb:455:in `exec'
/nix/store/s2ms874d5hdxbk1szzfgk3i737i95l3v-bundler-2.5.22/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/lib/bundler/vendor/thor/lib/thor/command.rb:28:in `run'
/nix/store/s2ms874d5hdxbk1szzfgk3i737i95l3v-bundler-2.5.22/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/lib/bundler/vendor/thor/lib/thor/invocation.rb:127:in `invoke_command'
/nix/store/s2ms874d5hdxbk1szzfgk3i737i95l3v-bundler-2.5.22/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/lib/bundler/vendor/thor/lib/thor.rb:527:in `dispatch'
/nix/store/s2ms874d5hdxbk1szzfgk3i737i95l3v-bundler-2.5.22/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/lib/bundler/cli.rb:35:in `dispatch'
/nix/store/s2ms874d5hdxbk1szzfgk3i737i95l3v-bundler-2.5.22/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/lib/bundler/vendor/thor/lib/thor/base.rb:584:in `start'
/nix/store/s2ms874d5hdxbk1szzfgk3i737i95l3v-bundler-2.5.22/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/lib/bundler/cli.rb:29:in `start'
/nix/store/s2ms874d5hdxbk1szzfgk3i737i95l3v-bundler-2.5.22/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/exe/bundle:28:in `block in <top (required)>'
/nix/store/s2ms874d5hdxbk1szzfgk3i737i95l3v-bundler-2.5.22/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/lib/bundler/friendly_errors.rb:117:in `with_friendly_errors'
/nix/store/s2ms874d5hdxbk1szzfgk3i737i95l3v-bundler-2.5.22/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/exe/bundle:20:in `<top (required)>'
/nix/store/9frhfchpd5lhc3cav0vgk0hkzf9xzf50-metasploit-bundler-env/lib/ruby/gems/3.3.0/bin/bundle:25:in `load'
/nix/store/9frhfchpd5lhc3cav0vgk0hkzf9xzf50-metasploit-bundler-env/lib/ruby/gems/3.3.0/bin/bundle:25:in `<main>'

Caused by:
LoadError: cannot load such file -- rspec/core (LoadError)
Did you mean?  spec/logging_helper
/nix/store/y8qwzhvbd3gvivzfpqqzjl4647xc5mzn-ruby3.3-bootsnap-1.18.4/lib/ruby/gems/3.3.0/gems/bootsnap-1.18.4/lib/bootsnap/load_path_cache/core_ext/kernel_require.rb:27:in `require'
/nix/store/gsgxngbaxzdg6yksafa7b0c6m5ilspaj-ruby3.3-zeitwerk-2.6.18/lib/ruby/gems/3.3.0/gems/zeitwerk-2.6.18/lib/zeitwerk/kernel.rb:34:in `require'
/nix/store/0jwccgcql6ms174v8kyhrzdg2wp9adfw-metasploit-framework-6.4.43/share/msf/Rakefile:14:in `<top (required)>'
/nix/store/9frhfchpd5lhc3cav0vgk0hkzf9xzf50-metasploit-bundler-env/lib/ruby/gems/3.3.0/gems/rake-13.2.1/exe/rake:27:in `<top (required)>'
/nix/store/s2ms874d5hdxbk1szzfgk3i737i95l3v-bundler-2.5.22/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/lib/bundler/cli/exec.rb:58:in `load'
/nix/store/s2ms874d5hdxbk1szzfgk3i737i95l3v-bundler-2.5.22/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/lib/bundler/cli/exec.rb:58:in `kernel_load'
/nix/store/s2ms874d5hdxbk1szzfgk3i737i95l3v-bundler-2.5.22/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/lib/bundler/cli/exec.rb:23:in `run'
/nix/store/s2ms874d5hdxbk1szzfgk3i737i95l3v-bundler-2.5.22/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/lib/bundler/cli.rb:455:in `exec'
/nix/store/s2ms874d5hdxbk1szzfgk3i737i95l3v-bundler-2.5.22/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/lib/bundler/vendor/thor/lib/thor/command.rb:28:in `run'
/nix/store/s2ms874d5hdxbk1szzfgk3i737i95l3v-bundler-2.5.22/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/lib/bundler/vendor/thor/lib/thor/invocation.rb:127:in `invoke_command'
/nix/store/s2ms874d5hdxbk1szzfgk3i737i95l3v-bundler-2.5.22/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/lib/bundler/vendor/thor/lib/thor.rb:527:in `dispatch'
/nix/store/s2ms874d5hdxbk1szzfgk3i737i95l3v-bundler-2.5.22/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/lib/bundler/cli.rb:35:in `dispatch'
/nix/store/s2ms874d5hdxbk1szzfgk3i737i95l3v-bundler-2.5.22/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/lib/bundler/vendor/thor/lib/thor/base.rb:584:in `start'
/nix/store/s2ms874d5hdxbk1szzfgk3i737i95l3v-bundler-2.5.22/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/lib/bundler/cli.rb:29:in `start'
/nix/store/s2ms874d5hdxbk1szzfgk3i737i95l3v-bundler-2.5.22/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/exe/bundle:28:in `block in <top (required)>'
/nix/store/s2ms874d5hdxbk1szzfgk3i737i95l3v-bundler-2.5.22/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/lib/bundler/friendly_errors.rb:117:in `with_friendly_errors'
/nix/store/s2ms874d5hdxbk1szzfgk3i737i95l3v-bundler-2.5.22/lib/ruby/gems/3.3.0/gems/bundler-2.5.22/exe/bundle:20:in `<top (required)>'
/nix/store/9frhfchpd5lhc3cav0vgk0hkzf9xzf50-metasploit-bundler-env/lib/ruby/gems/3.3.0/bin/bundle:25:in `load'
/nix/store/9frhfchpd5lhc3cav0vgk0hkzf9xzf50-metasploit-bundler-env/lib/ruby/gems/3.3.0/bin/bundle:25:in `<main>'
(See full trace by running task with --trace)
rspec not in bundle, so can't set up spec tasks.  To run specs ensure to install the development and test groups.
Database initialization successful
```
### Additional context

An issue exists on Rapid7/metasploit-framework for nixos issues. I believe it's unrelated, but linking here in case I'm wrong.
https://github.com/rapid7/metasploit-framework/issues/19889

Additionally, while the system metadata shows `24.11`, metasploit is being installed via a flake pointing to `nixos-unstable`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.80, NixOS, 24.11 (Vicuna), 24.11.20250228.b27ba4e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11"`
 - nixpkgs: `/nix/store/5k90vvmnhiyjfyz2fq2qcznb2l13c8x8-source`

### Notify maintainers

@makefu @fabaff
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/388825
