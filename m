From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clockify: 2.0.3 -> 2.1.6
Date: Fri, 10 Nov 2023 20:51:14 +0000
Message-ID: <266513.r1725609423@nixpkgs.nixlore.dev>
In-Reply-To: <266513@nixpkgs.nixlore.dev>
References: <266513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266513#pullrequestreview-1725609423
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, just a minor nit:

It seems the desktop entry has an explicit store reference.
```
$ cat result/share/applications/clockify.desktop | grep Exec
Exec=/nix/store/v6i7pqrx98vwkp8y7mg20w09ssr0s2w0-clockify-2.1.6/bin/clockify %U
```

The store path could be garbage collected. 
This is a problem in desktop environments like Gnome, where startup application desktop entries are copied into a separate directory.
Please change this into `Exec=clockify %U`
