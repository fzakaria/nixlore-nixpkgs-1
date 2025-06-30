From: "skiinganchor" <skiinganchor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Mon, 30 Jun 2025 08:47:47 +0000
Message-ID: <287923.c3018316358@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-3018316358
X-GitHub-Login: skiinganchor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Objectively: there is no consensus in nixpkgs (both have thousands of uses) nor are there any guidelines deprecating either. Hence you are free to use either function as you see fit.
> 
> So:
> 
> ```nix
> nativeBuildInputs = lib.optional condition [ foobar ];
> ```
> 
> vs.
> 
> ```nix
> nativeBuildInputs = lib.optionals condition [ foobar ];
> ```
> 
> Are both acceptable in your view?
> 
> I'm not trying to be controversial here, I am simply trying to understand what is considered valid and what is not.
> 
> We all know that Nix lacks a proper type system, and we have to work within that constraint. The practical reality is that our "job" as reviewers is to ensure that complexity does not increase with every updated line, while also maintaining consistency.
> 
> That consistency is sometimes implicitly handled by the language itself. For example, whether you use `lib.optional` or `lib.optionals` in `nativeBuildInputs`, the language will process it without issue. But in my opinion, it should not, at least not silently.
> 
> This is why I prefer being explicit by default, from the outset. It makes future refactoring easier and helps newcomers better understand what a Nix file is doing when they read it.

This PR is being hold for a long time because of this philosophical discussion. And actually this should not block it since many other modules are using both approaches. For now none `optional` and `optionals` are being deprecated and it is a topic for nix team to decide in the future. But I suggest to be more pragmatic and move on to merging this PR if no other blocking issue is found.

qbittorent is a leading client for torrents, and many NixOS users are using deluge (or others) only because this PR was not merged yet.

Friendly ping on people that requested changes @eclairevoyant @itslychee @zhaofengli
