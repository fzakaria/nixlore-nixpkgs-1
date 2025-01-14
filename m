From: "Illusion65" <Illusion65@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nss: fails to install provided programs, but no error msg on build/nix-shell -p
Date: Tue, 14 Jan 2025 15:38:01 +0000
Message-ID: <373725.c2590276239@nixpkgs.nixlore.dev>
In-Reply-To: <373725@nixpkgs.nixlore.dev>
References: <373725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373725#issuecomment-2590276239
X-GitHub-Login: Illusion65
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it's a caddy problem, but I might be able to reconfig. I've had caddy running on NixOS for a few months with no problem, but just added a new service that is only served over my private VPNs (private IP addresses only). In order to serve those over https, caddy needs to generate self-signed certificates - using `certutil`.  The caddy warning I get with this new config is (even when `nss.tools` is installed):

```
warning: \"certutil\" is not available, install \"certutil\" with \"apt install libnss3-tools\" or \"yum install nss-tools\" and try again"
```

I get another caddy-related issue: `failed to install root certificate`, which I'll track down myself - it looks like others have seen that before in the caddy forums.
