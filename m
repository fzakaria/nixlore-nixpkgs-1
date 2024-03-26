From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-user-dir man page missing XDG user dir names
Date: Tue, 26 Mar 2024 04:16:57 +0000
Message-ID: <299081.c2019352869@nixpkgs.nixlore.dev>
In-Reply-To: <299081@nixpkgs.nixlore.dev>
References: <299081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299081#issuecomment-2019352869
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's due to the borked formatting of the manpage itself:
```
$ gzip -d $(nix-build '<nixpkgs>' -A xdg-user-dirs)/share/man/man1/xdg-user-dir.1.gz -c | bat -r 40:43 -p
This command expects the name of an XDG user dir as argument\&. The possible names are:
.RS 4 DESKTOP .RE .RS 4 DOWNLOAD .RE .RS 4 TEMPLATES .RE .RS 4 PUBLICSHARE .RE .RS 4 DOCUMENTS .RE .RS 4 MUSIC .RE .RS 4 PICTURES .RE .RS 4 VIDEOS .RE
.SH "FILES"
.PP
```
Each macro should be on its own line, i.e.:
```man
.RS 4
DESKTOP
.RE
.RS 4
DOWNLOAD
.RE
```
