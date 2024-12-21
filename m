From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ruby_3_3`: LoadError: linked to incompatible libruby-3.3.4.so.3.3
Date: Sat, 21 Dec 2024 22:15:49 +0000
Message-ID: <343922.c2558254394@nixpkgs.nixlore.dev>
In-Reply-To: <343922@nixpkgs.nixlore.dev>
References: <343922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343922#issuecomment-2558254394
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, when you use `bundle install` for gems with C extensions it will compile gem at the time of installation, and that will point to /nix/store

if you use gems built by bundix you not going to have that issue, but we do sometimes need to run bundle install to update Gemfile.lock , so just need to be aware of this
