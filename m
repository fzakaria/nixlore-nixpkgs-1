From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Mon, 13 Nov 2023 02:53:04 +0000
Message-ID: <265783.c1807399334@nixpkgs.nixlore.dev>
In-Reply-To: <265783@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#issuecomment-1807399334
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Dosent `/proc` only contain the details of running processes? Since this is a oneshot it runs and dies, making the entry in proc only last a short time, right?

Yes, that's correct. I just wanted to eliminate that window if possible.
> Regardless of that the `data.json` will contain the ldap password. Unfortunately that is unavoidable due to the fact that secrets do [have to be plaintext](https://bitwarden.com/help/directory-sync-cli/#dbus-errors) It would be possible to delete it after the program ends, I'll see if I can get that working. As far as I cna tell it wont have an impact on performance.

I'm not really concerned about the `data.json`, since it can be given file permissions that keep others from reading it. I would guess the software automatically does so, but it would be good to check. Also good to make sure the `jq` command doesn't mess with those permissions. It could also be placed in `/run` so it doesn't go onto disk blocks, I assume, or does it truly need to survive reboots?

It does apparently ask for missing information interactively, so you may be able to get it to accept the api key on stdin when calling `login`, unless it's too smart and notices that stdin isn't a tty. Not sure yet about the ldap password.
