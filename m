From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] java: add {jre21, jre17, jre11}
Date: Mon, 07 Jul 2025 20:41:00 +0000
Message-ID: <422184.c3046459778@nixpkgs.nixlore.dev>
In-Reply-To: <422184@nixpkgs.nixlore.dev>
References: <422184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422184#issuecomment-3046459778
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

'upstream' no longer publishes JRE's separate from JDK's: their recommendation is that if you don't know what you want, just use the JDK.

If you want to create a 'minimal' image, you can use jlink to take only those modules from the JDK that you need. I've made that easy for nixpkgs users by creating the `jre.nix` that takes the desired list of modules as a parameter in https://github.com/NixOS/nixpkgs/pull/98383

It was a deliberate decision not to define a 'default set' of modules: for any given (set of) program(s), such a default set would either have too much or too little. If you're so far along the rabbithole that you know you want to only have given modules, it seems reasonable to expect you to figure out the exact list for your use case.

If we'd ship a 'jre' with a default set like this, I think that would cause confusion when users use that JRE with a program that needs any of the modules not in your default list. Also, it further increases the number of JDK variations we ship in the binary cache.
