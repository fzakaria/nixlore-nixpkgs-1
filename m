From: "pdg137" <pdg137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] Draft: discourse 3.1.0 backport to nixos-23.05
Date: Sat, 21 Oct 2023 03:50:40 +0000
Message-ID: <262450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262450
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to apply https://github.com/NixOS/nixpkgs/pull/250735 or https://github.com/NixOS/nixpkgs/pull/257294 to nixos-23.05 and keep running into this "Failed to open TCP connection to github.com:443" error when I run the tests:
```
_64-linux/3.2.0/sass-embedded-1.64.1/gem_make.out
current directory: /nix/store/am8avzjcmcd871rzmz5z44f86vvnn9c1-ruby3.2.2-sass-embedded-1.64.1/lib/ruby/gems/3.2.0/gems/sass-embedded-1.64.1/ext/sass
/nix/store/vh5zmcaji4pihr08sqb6z4zznshl2l3g-ruby-3.2.2/bin/ruby -rrubygems /nix/store/kd8ar4rzh880afhfc1zqd82g4iqxc9jd-ruby3.2.2-rake-13.0.6/lib/ruby/gems/3.2.0/gems/rake-13.0.6/exe/rake RUBYARCHDIR\=/nix/store/am8avzjcmcd871rzmz5z44f86vvnn9c1-ruby3.2.2-sass-embedded-1.64.1/lib/ruby/gems/3.2.0/extensions/x86_64-linux/3.2.0/sass-embedded-1.64.1 RUBYLIBDIR\=/nix/store/am8avzjcmcd871rzmz5z44f86vvnn9c1-ruby3.2.2-sass-embedded-1.64.1/lib/ruby/gems/3.2.0/extensions/x86_64-linux/3.2.0/sass-embedded-1.64.1
gem install --force --install-dir /nix/store/am8avzjcmcd871rzmz5z44f86vvnn9c1-ruby3.2.2-sass-embedded-1.64.1/lib/ruby/gems/3.2.0/gems/sass-embedded-1.64.1/ext/sass/ruby --no-document --ignore-dependencies --platform x86_64-linux-gnu --version 1.64.1 sass-embedded
fetch https://github.com/sass/dart-sass/releases/download/1.64.1/dart-sass-1.64.1-linux-x64.tar.gz
rake aborted!
SocketError: Failed to open TCP connection to github.com:443 (getaddrinfo: Temporary failure in name resolution)
/nix/store/am8avzjcmcd871rzmz5z44f86vvnn9c1-ruby3.2.2-sass-embedded-1.64.1/lib/ruby/gems/3.2.0/gems/sass-embedded-1.64.1/ext/sass/Rakefile:176:in `public_send'
/nix/store/am8avzjcmcd871rzmz5z44f86vvnn9c1-ruby3.2.2-sass-embedded-1.64.1/lib/ruby/gems/3.2.0/gems/sass-embedded-1.64.1/ext/sass/Rakefile:176:in `fetch'
/nix/store/am8avzjcmcd871rzmz5z44f86vvnn9c1-ruby3.2.2-sass-embedded-1.64.1/lib/ruby/gems/3.2.0/gems/sass-embedded-1.64.1/ext/sass/Rakefile:27:in `rescue in block in <top (required)>'
/nix/store/am8avzjcmcd871rzmz5z44f86vvnn9c1-ruby3.2.2-sass-embedded-1.64.1/lib/ruby/gems/3.2.0/gems/sass-embedded-1.64.1/ext/sass/Rakefile:21:in `block in <top (required)>'
/nix/store/kd8ar4rzh880afhfc1zqd82g4iqxc9jd-ruby3.2.2-rake-13.0.6/lib/ruby/gems/3.2.0/gems/rake-13.0.6/exe/rake:27:in `<main>'

Caused by:

/nix/store/am8avzjcmcd871rzmz5z44f86vvnn9c1-ruby3.2.2-sass-embedded-1.64.1/lib/ruby/gems/3.2.0/gems/sass-embedded-1.64.1/ext/sass/Rakefile:207:in `gem_install'
/nix/store/am8avzjcmcd871rzmz5z44f86vvnn9c1-ruby3.2.2-sass-embedded-1.64.1/lib/ruby/gems/3.2.0/gems/sass-embedded-1.64.1/ext/sass/Rakefile:23:in `block in <top (required)>'
/nix/store/kd8ar4rzh880afhfc1zqd82g4iqxc9jd-ruby3.2.2-rake-13.0.6/lib/ruby/gems/3.2.0/gems/rake-13.0.6/exe/rake:27:in `<main>'
Tasks: TOP => default => install => cli.rb => dart-sass
(See full trace by running task with --trace)
rm -rf /nix/store/am8avzjcmcd871rzmz5z44f86vvnn9c1-ruby3.2.2-sass-embedded-1.64.1/lib/ruby/gems/3.2.0/gems/sass-embedded-1.64.1/ext/sass/ruby

rake failed, exit code 1
```
I think that's related to removing the sass-embedded patch in https://github.com/NixOS/nixpkgs/pull/250735/commits/8e8a6ed409ea6333e7f408de89377fc98e930c96. But I don't understand it or know what to do to get it to work.  @TheNeikos @MTRNord do you have any suggestions?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/262450
base-commit: 80c1aab725151632ddc2a20caeb914e76dd0673c
