From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-keyring: chrome not detecting it
Date: Thu, 07 May 2026 13:19:38 +0000
Message-ID: <420969.c4397466110@nixpkgs.nixlore.dev>
In-Reply-To: <420969@nixpkgs.nixlore.dev>
References: <420969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420969#issuecomment-4397466110
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note this is potentially a regression, because I have in `nix-shell -p libsecret --run 'secret-tool search application chromium'`:

```
[/93]
label = Chromium Safe Storage
secret = ...
created = 2025-12-11 15:29:35
modified = 2025-12-11 15:29:35
schema = chrome_libsecret_os_crypt_password_v2
attribute.application = chromium
```

So at some point (exactly at `2025-12-11`) did my Chromium interact with `libsecret`. Since that's 6 months ago though, I am not sure whether I did some experimentation that day with explicit flags or so (couldn't find it in my shell history though), or if a change in nixpkgs caused that.
