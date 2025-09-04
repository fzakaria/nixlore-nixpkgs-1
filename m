From: "Masrkai" <Masrkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: metasploit-framework: msfdb init fails with 'cannot load such file -- rspec/core'
Date: Thu, 04 Sep 2025 08:08:27 +0000
Message-ID: <388825.c3252424789@nixpkgs.nixlore.dev>
In-Reply-To: <388825@nixpkgs.nixlore.dev>
References: <388825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388825#issuecomment-3252424789
X-GitHub-Login: Masrkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fast forward to today on the issue here:
https://github.com/rapid7/metasploit-framework/issues/19889

I think the issue is the metasploit expression,
> Best guess: msfdb calls `bundle exec rake` from the location of the framework, here:

catch this `exec`, i guess this is our best lead yet 
The issue stems from directory permissions or noexec mounts in NixOS defaults 

so i guess metasploit needs FHS compliance which is provided by NixOS using FHS environment,
i hope someone with more experience and time can take it from there
