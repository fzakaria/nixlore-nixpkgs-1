From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gradle fetchDeps is platform-dependent
Date: Tue, 17 Dec 2024 15:47:50 +0000
Message-ID: <365375.c2548817134@nixpkgs.nixlore.dev>
In-Reply-To: <365375@nixpkgs.nixlore.dev>
References: <365375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365375#issuecomment-2548817134
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gradle builds scripts are Turing-complete, and dependency resolution is Turing-complete as well, the only way to remotely achieve anything like automatically fetching dependencies for all platforms would be static analysis of Gradle build scripts, which is definitely out of scope, the current integration took a lot of effort already. Please look at some of the existing Gradle packages - they run Gradle multiple times in the update script to fetch dependencies for all platforms.

Which is to say, `fetchDeps` can't *not* be platform-dependent, no matter how you implement it, because of how Gradle works.

I did have the idea of automatically detecting some common architecture names in filenames and automatically fetching jar files by substituting the architecture in the URL - it doesn't sound like too good of an idea, but it could be enabled with a whitelist or behind a flag as an experimental feature.
