From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] globalprotect-openconnect: add core logic and packages for 2.x releases
Date: Mon, 07 Oct 2024 08:24:59 +0000
Message-ID: <316526.c2396249839@nixpkgs.nixlore.dev>
In-Reply-To: <316526@nixpkgs.nixlore.dev>
References: <316526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316526#issuecomment-2396249839
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works:
```console 
$ gpauth <portal> --browser work-browser 2>/dev/null | sudo gpclient connect <portal> --cookie-on-stdin
```
This too (the `-E` is key):
```console
$ sudo -E gpclient connect <portal> --browser work-browser
```
I'm still keeping `v1` due to ergonomics, though. It's nice to have a UI that sits on the system tray with a built-in webview where the authentication can be performed, so there's no messing around with different browsers and no need for `sudo`. For instance, I use two different Firefox profiles and this can be problematic with terminal clients that assume a default browser instance.
