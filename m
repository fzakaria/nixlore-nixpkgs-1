From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox "toast" desktop notifications don't draw properly
Date: Mon, 25 Mar 2024 06:17:08 +0000
Message-ID: <288236.c2017303197@nixpkgs.nixlore.dev>
In-Reply-To: <288236@nixpkgs.nixlore.dev>
References: <288236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288236#issuecomment-2017303197
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How can I figure that out?

That would be whatever takes `org.freedesktop.Notifications` service on the session bus. You can get the PID via the following command:
```
busctl --user call org.freedesktop.DBus /org/freedesktop/DBus org.freedesktop.DBus GetConnectionUnixProcessID s org.freedesktop.Notifications
```
Then via the PID:
```
ps -p <PID # goes here> -o comm=
```
