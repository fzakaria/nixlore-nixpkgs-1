From: "antholeole" <antholeole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: restore the ability to find ambient programs
Date: Tue, 13 Aug 2024 22:38:54 +0000
Message-ID: <333642.c2287285711@nixpkgs.nixlore.dev>
In-Reply-To: <333642@nixpkgs.nixlore.dev>
References: <333642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333642#issuecomment-2287285711
X-GitHub-Login: antholeole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron Personally, I still prefer the path modification: Things feel quite a bit neater in the current configuration

currently:
```
/nix/store/y9l939z5agzdmy7jc0bkzipy4y8skb6p-kakoune-2024.05.18/share/kak/
-> autoload/<some plugins>
-> colors/<some themes>
-> rc/<some config>
-> bin/<some binaries>
```
by putting binaries in it in that directory, you'd end up with:
```
/nix/store/y9l939z5agzdmy7jc0bkzipy4y8skb6p-kakoune-2024.05.18/share/kak/
-> autoload/<some plugins>/...
-> colors/<some themes>/...
-> rc/<some config>/...
-> hop.kak
-> ...other binaries
```
I wouldn't mind renaming the folder to libexec, though. emilazy's point is valid and correct.

Thoughts? I'd accept a veto, but this feels to me like the better way to implement this if we were going to expose binaries to kakoune at all.
