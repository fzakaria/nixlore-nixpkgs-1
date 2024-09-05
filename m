From: "amiryal" <amiryal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?bundlerEnv:_can=E2=80=99t_use_more_than_one_gem_from_the_same_G?= =?utf-8?q?it_repo?=
Date: Thu, 05 Sep 2024 12:11:56 +0000
Message-ID: <339783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339783
X-GitHub-Login: amiryal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

As was already noted before in #59284, it is not possible currently to build a `bundlerEnv` derivation from a `Gemfile.lock` that depends on more than one gem from the same Git repository.

### Steps To Reproduce

1. Create a `Gemfile`:
```ruby
source 'https://rubygems.org/'

gem 'activemodel', github: 'rails/rails' # depends on 'activesupport' from the same repo
```
2. Generate `gemset.nix`:
```console
$ BUNDLE_FORCE_RUBY_PLATFORM=1 nix run nixpkgs#bundler lock
$ nix run nixpkgs#bundix
```
3. Attempt to use the gemset:
```console
$ nix-shell -I nixpkgs="$(nix flake metadata --json nixpkgs | nix run nixpkgs#jq -- .path -r)" -p 'bundlerEnv { name = "test"; gemdir = ./.; }'
```
This fails with the error message:
```
error: collision between `/nix/store/z8gyqpp6ci9fwy9snm2rjr7wfmjrirbv-ruby3.1-activesupport-f698d735bfd2/lib/ruby/gems/3.1.0/bundler/gems/rails-f698d735bfd2/.git/index' and `/nix/store/w0nvflbz30paiad7ksskggbzkrb0sgg1-ruby3.1-activemodel-f698d735bfd2/lib/ruby/gems/3.1.0/bundler/gems/rails-f698d735bfd2/.git/index'
```
I.e. both gems contain the same `/lib/ruby/gems/3.1.0/bundler/gems/rails-f698d735bfd2/.git/` directory, causing a collision.

### Expected behavior

Most importantly, it should not fail, no matter the implementation detail of the solution.

A secondary goal may be to save some space by deduplication, as suggested by https://github.com/NixOS/nixpkgs/pull/59284#issuecomment-481916902.

### Notify maintainers

@manveru @zimbatm

### Metadata
```console
$ nix-shell -I nixpkgs="$(nix flake metadata --json nixpkgs | nix run nixpkgs#jq -- .path -r)" -p nix-info --run 'nix-info -m'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-41-generic, Ubuntu, 24.04.1 LTS (Noble Numbat), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `not found`
```
```console
$ nix flake metadata --json nixpkgs | nix run nixpkgs#jq -- .resolvedUrl -r
github:NixOS/nixpkgs/13fe00cb6c75461901f072ae62b5805baef9f8b2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339783
