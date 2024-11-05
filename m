From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {segger-jlink,nrfconnect,nrf-command-line-tools}: drop
Date: Tue, 05 Nov 2024 21:08:46 +0000
Message-ID: <353880.c2458154992@nixpkgs.nixlore.dev>
In-Reply-To: <353880@nixpkgs.nixlore.dev>
References: <353880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353880#issuecomment-2458154992
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see where you're coming from. As I mentioned earlier, I would be happy to try to work out some warnings for nixpkgs developers not to copy from this example, as well as more severe warnings for the user regarding both legality and security issues. I can't really think of anything better than eval warnings and comments in the file for now, but I'm open for ideas. An update to the README regarding insecure packages would be good as well.

The current system for accepting the license is also not really optimal. The reason behind the license-check-in-config thing is that unlike many other pieces of proprietary software that lets you accept the license when you boot the program, this requires you to read and accept the license before you download the program. We could have used the `requireFile` approach, but since there is no username and password involved this seems (to me) like an better middleground. Even if the QT4 dependent part is removed, this part might warrant a warning comment not to copy the pattern just for any reason as well.
