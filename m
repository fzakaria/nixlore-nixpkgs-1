From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghidra
Date: Sun, 05 Jan 2025 01:17:53 +0000
Message-ID: <370662.c2571461134@nixpkgs.nixlore.dev>
In-Reply-To: <370662@nixpkgs.nixlore.dev>
References: <370662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370662#issuecomment-2571461134
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, thanks for the report. It's certainly strange that ghidra is building those. Maybe it's building both the x64 and arm64 binaries for macos "in case" the end-user uses an x64 JVM to run ghidra? But I haven't been able to track down the code that would be responsible for this in gradle (though I must confess I'm not super comfortable with the inner workings of gradle).

Anyhow, we should be able to add your workaround when building for arm64 macos.
