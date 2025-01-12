From: "httpdev" <httpdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] davinci-resolve and davinci-resolve-studio: fix panel support and add missing applications
Date: Sun, 12 Jan 2025 20:50:02 +0000
Message-ID: <370719.c2585911769@nixpkgs.nixlore.dev>
In-Reply-To: <370719@nixpkgs.nixlore.dev>
References: <370719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370719#issuecomment-2585911769
X-GitHub-Login: httpdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, I have found some more time to work on this. It was a bit tricky because the binary distribution is a mess - it consists of several binaries which each come with their own (incompatible) .so libraries. This required a slight modification to the wrapper so they can each live in their own happy space.

The RAW player is now working and all MIME types are correctly added with their icons. I have also added a command `davinci-resolve-studio-python` which runs Python inside the FHS environment and allows external scripting. An example is in the longDescription.

I have edited the top comment to reflect the changes.
