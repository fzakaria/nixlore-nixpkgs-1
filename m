From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tabby-terminal: init at 1.0.223
Date: Wed, 01 Jan 2025 16:40:25 +0000
Message-ID: <368048.c2567073417@nixpkgs.nixlore.dev>
In-Reply-To: <368048@nixpkgs.nixlore.dev>
References: <368048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368048#issuecomment-2567073417
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lucasew, if you have time, could you help me write an update script for this package? It looks to be considerably complicated as we have to manually update all the hashes in `pkg-hashes.json`, which the stock update script(s) don't seem to understand.

For npm, at least, there is a bug where it doesn't update the package-lock.json hashes in some packages and some upstreams didn't care enough about the issue to fix, or let us fix it, then I setup a tool to update them at fetch time. Basically a postFetch in src. IDK how it would look for yarn tho.

How do you generate this JSON file? I found a way to run a specific script on a update script, which I use in flet-client-flutter to update the json lockfile.
