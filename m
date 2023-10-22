From: "pdg137" <pdg137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Draft: discourse 3.1.0 backport to nixos-23.05
Date: Sun, 22 Oct 2023 18:10:30 +0000
Message-ID: <262450.c1774161228@nixpkgs.nixlore.dev>
In-Reply-To: <262450@nixpkgs.nixlore.dev>
References: <262450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262450#issuecomment-1774161228
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The -L gives more info, still not sure what it means since there are various errors and yet it keeps running:
```
$ nix build -L -v -f. nixosTests.discourse
...
discourse-assets> app/assets/javascripts/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/8w46c2hf7hclc5p3adyi85bm67gpikqf-nodejs-18.17.1/bin/node"
discourse-assets> Waiting for Redis and PostgreSQL to be ready..
discourse-assets> psql: error: connection to server on socket "/build/.s.PGSQL.5432" failed: No such file or directory
discourse-assets>       Is the server running locally and accepting connections on that socket?
discourse-assets> 2023-10-22 18:07:42.194 UTC [634] LOG:  starting PostgreSQL 14.9 on x86_64-pc-linux-gnu, compiled by gcc (GCC) 12.2.0, 64-bit
discourse-assets> 2023-10-22 18:07:42.195 UTC [634] LOG:  listening on IPv4 address "127.0.0.1", port 5432
discourse-assets> 2023-10-22 18:07:42.200 UTC [634] LOG:  listening on Unix socket "/build/.s.PGSQL.5432"
discourse-assets> 2023-10-22 18:07:42.205 UTC [638] LOG:  database system was shut down at 2023-10-22 18:07:42 UTC
discourse-assets> 2023-10-22 18:07:42.210 UTC [634] LOG:  database system is ready to accept connections
discourse-assets> CREATE ROLE
discourse-assets> CREATE DATABASE
discourse-assets> CREATE EXTENSION
discourse-assets> CREATE EXTENSION
discourse-assets> fatal: not a git repository (or any of the parent directories): .git
discourse-assets> > Seeding theme and color schemes
discourse-assets> #<Thread:0x00007fffea44b000 /nix/store/x2v29wk5sdpsrn0vcna09rq30v0kijsz-ruby3.2.2-sass-embedded-1.64.1/lib/ruby/gems/3.2.0/gems/sass-embedded-1.64.1/lib/sass/embedded/dispatcher.rb:17 run> terminated with exception (report_on_exception is true):
discourse-assets> /nix/store/x2v29wk5sdpsrn0vcna09rq30v0kijsz-ruby3.2.2-sass-embedded-1.64.1/lib/ruby/gems/3.2.0/gems/sass-embedded-1.64.1/lib/sass/embedded/dispatcher.rb:79:in `receive_proto': undefined method `receive_proto' for nil:NilClass (NoMethodError)
discourse-assets>           @mutex.synchronize { @observers[id] }.receive_proto(proto)
discourse-assets>                                                ^^^^^^^^^^^^^^
discourse-assets>       from /nix/store/x2v29wk5sdpsrn0vcna09rq30v0kijsz-ruby3.2.2-sass-embedded-1.64.1/lib/ruby/gems/3.2.0/gems/sass-embedded-1.64.1/lib/sass/embedded/dispatcher.rb:19:in `block (2 levels) in initialize'
discourse-assets>       from /nix/store/x2v29wk5sdpsrn0vcna09rq30v0kijsz-ruby3.2.2-sass-embedded-1.64.1/lib/ruby/gems/3.2.0/gems/sass-embedded-1.64.1/lib/sass/embedded/dispatcher.rb:18:in `loop'
discourse-assets>       from /nix/store/x2v29wk5sdpsrn0vcna09rq30v0kijsz-ruby3.2.2-sass-embedded-1.64.1/lib/ruby/gems/3.2.0/gems/sass-embedded-1.64.1/lib/sass/embedded/dispatcher.rb:18:in `block in initialize'
[1/0/25 built] building discourse-assets-3.1.0 (buildPhase)
```
