From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: fix waylandSupported=false to actually disable wayland
Date: Mon, 01 Jan 2024 16:05:11 +0000
Message-ID: <277807.c1873383014@nixpkgs.nixlore.dev>
In-Reply-To: <277807@nixpkgs.nixlore.dev>
References: <277807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277807#issuecomment-1873383014
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not convinced we should support headless environments – does GTK 3 even support it? I think you would still need headless Wayland compositor/X Server/web browser for Broadway.

The fact that we can choose rendering backends for (GUI) **frameworks** such as `gtk` and `Qt` should IMHO mean that we can opt out of the backends at the granularity level that is supported by the build configuration. This is needed for things to work in `noXlibs = true` envs, which is a valid use case.

I suspect there are quite many packages that have a single code-base for client and server use (in my case `calibre`), that are intended for optional headless usage but based on `Qt` or `gtk`, since these are frameworks doing more than just UI stuff. I think that should mean we have to enable such frameworks to be optionally built with UI stuff removed as much as possible, so we can slim down their transitive dependencies for headless usage significantly. The fact they currently fail to build on headless environments means any changes supporting an increase in the number of successful builds constitutes an improvement of `nixpkgs`.

My particular issue doesn't stop here, because `Qt` has a lot of issues with `noXlibs` and/or headless as well which it seems can be solved in a similar fashion, ultimately improving the possibilities within `nixpkgs` while having unchanged defaults.

(For `Qt` this is going to be more complicated though so I have to find out how to use the `*Scope` stuff I guess)
