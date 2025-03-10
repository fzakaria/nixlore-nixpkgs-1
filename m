From: "TheToddLuci0" <TheToddLuci0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: metasploit-framework: msfdb init fails with 'cannot load such file -- rspec/core'
Date: Mon, 10 Mar 2025 22:59:22 +0000
Message-ID: <388825.c2712034422@nixpkgs.nixlore.dev>
In-Reply-To: <388825@nixpkgs.nixlore.dev>
References: <388825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388825#issuecomment-2712034422
X-GitHub-Login: TheToddLuci0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Best guess: msfdb calls `bundle exec rake` from the location of the framework, here:
https://github.com/rapid7/metasploit-framework/blob/992b01b3946f3a7b10b2ed7649fa8a010d286cc0/msfdb#L204-L208

Something may be getting lost in translation with that raw call
