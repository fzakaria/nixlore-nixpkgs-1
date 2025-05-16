From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: remove unneeded dependencies
Date: Fri, 16 May 2025 21:48:35 +0000
Message-ID: <407724.c2887732116@nixpkgs.nixlore.dev>
In-Reply-To: <407724@nixpkgs.nixlore.dev>
References: <407724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407724#issuecomment-2887732116
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to load over XWayland:

```
Error: os error at /build/ruffle-0-nightly-2025-05-11-vendor/winit-0.30.9/src/platform_impl/linux/mod.rs:787: Failed to load one of xlib's shared libraries
```

(I'd like to add a NixOS test for this at some point, but oh well.)

I'm also wondering if we can tell with higher certainty that we really don't need the gapps wrapper. I'm running on KDE with the KDE portal so e.g. the file dialog will obviously work just fine without GLib schemas, but there may be a case (say, on an environment like SwayWM, where you won't have env pollution) where some library (a message box library?) tries to invoke GTK and runs afoul of GLib schema issues. Unfortunately, it's quite a PITA to actually find situations like this, especially since env pollution commonly makes things look like they are working when they are not.
