From: "fazo96" <fazo96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.firefox.nativeMessagingHosts not working
Date: Thu, 14 Mar 2024 09:43:30 +0000
Message-ID: <281710.c1997038618@nixpkgs.nixlore.dev>
In-Reply-To: <281710@nixpkgs.nixlore.dev>
References: <281710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281710#issuecomment-1997038618
X-GitHub-Login: fazo96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fix the issue thanks to @zeorin. I had this in my config:

```nix
environment.systemPackages = [ pkgs.firefox-wayland ];
```

And it didn't work on Plasma 6. The Plasma integration would not connect to the host.

I changed it to this:

```nix
programs.firefox.enable = true;
```

And now it works correctly. I also have plasma 6 enabled and I am on the unstable channel.
