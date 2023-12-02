From: "jjpe" <jjpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fusuma package is broken
Date: Sat, 02 Dec 2023 12:27:37 +0000
Message-ID: <271651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271651
X-GitHub-Login: jjpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The fusuma program in the package of the same name crashes when trying to run it.
The breaking change causing this issue was made somewhere in the last 56 days:
That's when I last updated this particular host, after which everything was still working fine.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install "fusuma" package
2. Try to run fusuma

### Expected behavior
I expected fusuma to start running and be available for use.

### Screenshots
N/A

### Additional context
Instead of displaying the expected behavior, the program crashes:
```
[j@lear:~]$ fusuma
/nix/store/fqkm6wvfwqc61zrdhj70idxh433k7s9f-bundler-2.4.22/lib/ruby/gems/3.1.0/gems/bundler-2.4.22/lib/bundler/definition.rb:418:in `ensure_equivalent_gemfile_and_lockfile': Your lock file has an invalid dependency "fusuma-plugin-keypress", but the lockfile can't be updated because frozen mode is set (Bundler::ProductionError)

Run `bundle install` elsewhere and add the updated ../../nix/store/cxvnqijdzqzvcgzfr3yfbd747rayyyax-gemfile-and-lockfile/Gemfile to version control.
        from /nix/store/fqkm6wvfwqc61zrdhj70idxh433k7s9f-bundler-2.4.22/lib/ruby/gems/3.1.0/gems/bundler-2.4.22/lib/bundler/runtime.rb:13:in `setup'
        from /nix/store/fqkm6wvfwqc61zrdhj70idxh433k7s9f-bundler-2.4.22/lib/ruby/gems/3.1.0/gems/bundler-2.4.22/lib/bundler.rb:162:in `setup'
        from /nix/store/bmnv77d88lrwc4v87n7hg8yv5g5xn2rd-fusuma-3.1.0/bin/.fusuma-wrapped:33:in `<main>'

[j@lear:~]$ 
```
In addition, if I clone the [fusuma](https://github.com/iberianpig/fusuma) repo, then  open a `nix-shell -p ruby libinput` and run the cloned project in that nix-shell, that runs successfully unmodified on the same host.

### Notify maintainers
@wegank
@ebardie
@katexochen

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
[j@lear:~]$ nix-shell -p nix-info --run "nix-info -m"
these 5 paths will be fetched (0.68 MiB download, 9.97 MiB unpacked):
  /nix/store/qmfxld7qhk8qxlkx1cm4bkplg1gh6jgj-file-5.45
  /nix/store/c54kyc3vn0jbq5hznimvx6wz15jxw8jq-gnu-config-2023-09-19
  /nix/store/v4iswb5kwj33l46dyh2zqh0nkxxlr3mz-gnumake-4.4.1
  /nix/store/wr08yanv2bjrphhi5aai12hf2qz5kvic-stdenv-linux
  /nix/store/9vk5fqaik9zx14zpfxipg7lxkdk8c5g9-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/c54kyc3vn0jbq5hznimvx6wz15jxw8jq-gnu-config-2023-09-19' from 'https://cache.nixos.org'...
copying path '/nix/store/qmfxld7qhk8qxlkx1cm4bkplg1gh6jgj-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/v4iswb5kwj33l46dyh2zqh0nkxxlr3mz-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/9vk5fqaik9zx14zpfxipg7lxkdk8c5g9-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/wr08yanv2bjrphhi5aai12hf2qz5kvic-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 24.05 (Uakari), 24.05pre554114.e92039b55bcd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - channels(j): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271651
