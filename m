From: "rosslyn-beckynorville" <rosslyn-beckynorville@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rexml: 3.2.8 -> 3.3.0
Date: Tue, 02 Jul 2024 12:07:35 +0000
Message-ID: <319727.c2202996562@nixpkgs.nixlore.dev>
In-Reply-To: <319727@nixpkgs.nixlore.dev>
References: <319727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319727#issuecomment-2202996562
X-GitHub-Login: rosslyn-beckynorville
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, I'm on Nixos stable 24.05.2150.89c49874fb15 when running "rails new whatever" I get this error:
>
> ```
> An error occurred while installing strscan (3.1.0), and Bundler cannot continue.
> In Gemfile:
>   selenium-webdriver was resolved to 4.22.0, which depends on
>     rexml was resolved to 3.3.1, which depends on
>       strscan
> ```
>
> shell.nix
>
> ```nix
> { pkgs ? import <nixpkgs> {} }:
>   pkgs.mkShellNoCC {
>     packages = with pkgs; [ 
>       ( ruby_3_2.withPackages (ps: with ps; [ rails ]))
>     ];
> }
> ```
>
> Also tried: `( ruby.withPackages (ps: with ps; [ rails ]))` - builds (ruby version: 3.1.5) `( ruby_3_2.withPackages (ps: with ps; [ rails ]))` - fails (ruby version: 3.2.4) `( ruby_3_3.withPackages (ps: with ps; [ rails ]))` - fails (ruby version: 3.3.2)

Yes same here, trying to run Selenium tests in Ruby against ADO's hosted Windows agents. I've had to revert all the way back to Rexml 3.2.6, the last known version that worked for me. Anything after that requires a reference to strscan which doesn't seem to work at all on these hosted environments.
```
2024-07-02T11:57:12.4023602Z Fetching gem metadata from https://rubygems.org/.
2024-07-02T11:57:12.4455107Z Fetching bundler 2.5.11
2024-07-02T11:57:12.7233151Z Installing bundler 2.5.11
2024-07-02T11:57:18.3563695Z Fetching gem metadata from https://rubygems.org/....
2024-07-02T11:57:18.3648592Z Fetching base64 0.2.0
2024-07-02T11:57:18.3819095Z Fetching concurrent-ruby 1.3.3
2024-07-02T11:57:18.5044311Z Installing base64 0.2.0
2024-07-02T11:57:18.5246003Z Installing concurrent-ruby 1.3.3
2024-07-02T11:57:18.5323860Z Fetching diff-lcs 1.5.1
2024-07-02T11:57:18.5564461Z Installing diff-lcs 1.5.1
2024-07-02T11:57:18.8228034Z Fetching http-2-next 1.0.3
2024-07-02T11:57:18.8519930Z Installing http-2-next 1.0.3
2024-07-02T11:57:19.0170095Z Fetching logger 1.6.0
2024-07-02T11:57:19.0689232Z Installing logger 1.6.0
2024-07-02T11:57:19.1034824Z Fetching strscan 3.1.0
2024-07-02T11:57:19.1306406Z Installing strscan 3.1.0 with native extensions
2024-07-02T11:57:19.2313870Z Fetching rspec-support 3.13.1
2024-07-02T11:57:19.2737360Z Installing rspec-support 3.13.1
2024-07-02T11:57:20.4624043Z Fetching rubyzip 2.3.2
2024-07-02T11:57:20.5067579Z Installing rubyzip 2.3.2
2024-07-02T11:57:21.4726135Z Fetching websocket 1.2.10
2024-07-02T11:57:21.4726364Z Installing websocket 1.2.10
2024-07-02T11:57:22.4853883Z Fetching httpx 1.2.6
2024-07-02T11:57:22.4859131Z Installing httpx 1.2.6
2024-07-02T11:57:26.5118607Z Fetching i18n 1.14.5
2024-07-02T11:57:26.5118975Z Installing i18n 1.14.5
2024-07-02T11:57:26.5238051Z Fetching rspec-core 3.13.0
2024-07-02T11:57:26.5626465Z Installing rspec-core 3.13.0
2024-07-02T11:57:27.4189288Z Fetching rspec-expectations 3.13.1
2024-07-02T11:57:27.4454266Z Installing rspec-expectations 3.13.1
2024-07-02T11:57:27.9722753Z Fetching rspec-mocks 3.13.1
2024-07-02T11:57:28.0084570Z Installing rspec-mocks 3.13.1
2024-07-02T11:57:28.4223162Z Fetching faker 3.4.1
2024-07-02T11:57:28.5491120Z Installing faker 3.4.1
2024-07-02T11:57:34.2683772Z Fetching rspec_junit_formatter 0.6.0
2024-07-02T11:57:34.3201571Z Installing rspec_junit_formatter 0.6.0
2024-07-02T11:57:34.4256798Z Fetching rspec 3.13.0
2024-07-02T11:57:34.4588988Z Installing rspec 3.13.0
2024-07-02T11:58:04.9586394Z Gem::Ext::BuildError: ERROR: Failed to build gem native extension.
2024-07-02T11:58:04.9586876Z 
2024-07-02T11:58:04.9587277Z current directory:
2024-07-02T11:58:04.9588113Z C:/hostedtoolcache/windows/Ruby/3.1.6/x64/lib/ruby/gems/3.1.0/gems/strscan-3.1.0/ext/strscan
2024-07-02T11:58:04.9588590Z C:/hostedtoolcache/windows/Ruby/3.1.6/x64/bin/ruby.exe -I
2024-07-02T11:58:04.9588934Z C:/hostedtoolcache/windows/Ruby/3.1.6/x64/lib/ruby/3.1.0 extconf.rb
2024-07-02T11:58:04.9591204Z checking for onig_region_memsize() in ruby.h... yes
2024-07-02T11:58:04.9591617Z checking for rb_reg_onig_match() in ruby.h... no
2024-07-02T11:58:04.9591880Z creating Makefile
2024-07-02T11:58:04.9592076Z 
2024-07-02T11:58:04.9592300Z current directory:
2024-07-02T11:58:04.9592851Z C:/hostedtoolcache/windows/Ruby/3.1.6/x64/lib/ruby/gems/3.1.0/gems/strscan-3.1.0/ext/strscan
2024-07-02T11:58:04.9593346Z make DESTDIR\= sitearchdir\=./.gem.20240702-3932-u94fet
2024-07-02T11:58:04.9593752Z sitelibdir\=./.gem.20240702-3932-u94fet clean
2024-07-02T11:58:04.9593974Z 
2024-07-02T11:58:04.9594195Z current directory:
2024-07-02T11:58:04.9594619Z C:/hostedtoolcache/windows/Ruby/3.1.6/x64/lib/ruby/gems/3.1.0/gems/strscan-3.1.0/ext/strscan
2024-07-02T11:58:04.9595080Z make DESTDIR\= sitearchdir\=./.gem.20240702-3932-u94fet
2024-07-02T11:58:04.9595462Z sitelibdir\=./.gem.20240702-3932-u94fet
2024-07-02T11:58:04.9595861Z generating strscan-x64-mingw-ucrt.def
2024-07-02T11:58:04.9596141Z make: *** No rule to make target
2024-07-02T11:58:04.9596591Z '/C/hostedtoolcache/windows/Ruby/3.1.6/x64/include/ruby-3.1.0/ruby.h', needed by
2024-07-02T11:58:04.9596949Z 'strscan.o'.  Stop.
2024-07-02T11:58:04.9597124Z 
2024-07-02T11:58:04.9597381Z make failed, exit code 2
```
The error message is not helpful, the required files are present when I look in the directory specified.
This exact error occurs on Win2022 hosted agent images.

I get a slightly different error in Win2019, the gems will install but then execution of the tests fails due to not being able to find /gems/3.1.0/gems/strscan-3.1.0/lib/strscan.so

NOTE: I can work around this by using "gem install --user-install" rather than using Bundler, but not everyone has this luxury.
