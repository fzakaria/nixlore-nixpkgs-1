From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bisq2: tor not installed error
Date: Tue, 18 Feb 2025 16:11:36 +0000
Message-ID: <383121.c2666179537@nixpkgs.nixlore.dev>
In-Reply-To: <383121@nixpkgs.nixlore.dev>
References: <383121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383121#issuecomment-2666179537
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need you to check something for me.

1. Run bisq2 from a terminal.
2. After you get the error, go ahead and exit Bisq.
3. Go back to the terminal and scroll up to the beginning of the log.
4. Check to see if you see the following: `line 7: rm: No such file or directory`

In short, there's an impurity in the launcher script; coreutils is missing. Tor is already a dependency, but there's another missing dependency which I haven't found yet.
