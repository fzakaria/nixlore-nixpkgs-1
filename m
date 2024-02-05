From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Mon, 05 Feb 2024 13:15:32 +0000
Message-ID: <285660.c1926984782@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#issuecomment-1926984782
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@misumisumi and the question that really bothers me: are you sure `/usr/lib/pentablet/conf` is actually writable by design (say on debian) and is being written into? I doubt that so much just coming from my debian experience, such files are not supposed to be rewritten after installation, it goes far against what is recommended. Have you actually checked it? If you don't mind could you please collect a `strace` output of your working version. I mean can you start the working pentablet you have with `strace`, change something so that _supposedly_ it rewrites the config file(s) and send the `strace` output?

```bash
strace -o pentablet.strace -f PenTablet #or whatever the executable is called in your case
````
