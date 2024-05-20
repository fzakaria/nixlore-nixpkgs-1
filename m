From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: Documentation Updates
Date: Mon, 20 May 2024 22:17:49 +0000
Message-ID: <313252.c2121309843@nixpkgs.nixlore.dev>
In-Reply-To: <313252@nixpkgs.nixlore.dev>
References: <313252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313252#issuecomment-2121309843
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Yes, once release happens we should delete all K3s versions that exist in `nixos-stable` but the latest. And add the aliases warnings (for those versions).
> 
> This is one point where I disagree on the process given those branches still receive upstream support, but something we can discuss as part of any documentation update work.

I also don't like we having to rush versions forward and to drop versions too early. For a brief moment we were more relaxed on this, but a NixOS release manager intervened such that we would not have EOL versions **by the end** of a NixOS release. Most of the existing K3s documentation was born out of that. @euank tried his best to explain the situation to the release manager. And @euank got away with keeping K3s in nixpkgs. Fortunately, recently Jon Ringer & Wegank came to the understanding that we could judge it by ourselves [within certain limits], which makes things easier, and so we are in a middle ground. A sane approach to this. Because honestly we don't have the resources to handle everything perfectly. Nixpkgs doesn't want packages versioned and wants to drop packages ASAP because build resources are limited and there are security considerations like having to handle CVEs, etc. And other philosophical considerations.

What we got now can work. If somebody still needs some earlier version it is possible to reference it in as a new nixpkgs input. But obviously, it is not as convenient as just pointing to the wanted version label.
