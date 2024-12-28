From: "rwolfson" <rwolfson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 4.7.0.4312 -> 2024.8.5191
Date: Sat, 28 Dec 2024 09:52:36 +0000
Message-ID: <344875.c2564284126@nixpkgs.nixlore.dev>
In-Reply-To: <344875@nixpkgs.nixlore.dev>
References: <344875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344875#issuecomment-2564284126
X-GitHub-Login: rwolfson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's great! Just noting that when I was trying this out, it looks like both PCOIP and DCV modes seem to use separate sub-processes and can independently fail once you get past the login screen, at connection time. AFAIK, the client doesn't know the protocol until you authenticate, as the protocol setting is Workspace-level.

A couple of things I encountered:
* PCOIP specifically was looking for `lsb_release -r` to return `Release: 20.04`, else you get an error saying it's not on Ubuntu 20. Note I don't believe the 22.04 (Jammy) client has PCOIP support at all, so it might be the case that only having a working `lsb_release` is sufficient (but you'd need to test/confirm). I see you have this covered in the PR already, just mentioning as a reference.
* DCV would crash silently when trying to connect, and return to the login window. There is a `dcvclient` command you can run directly, from one of the package directories. This command is not functional on its own as far as I know, but is useful for seeing the output on the command-line.
    * This helped debug a library error on start
    * This also had slightly more verbose output for some GTK errors after fixing the library error, and was crashing in a way that generated a core dump file. There are a couple of GTK environment-building commands that need to be run post-file-extraction, that I grabbed from the .deb file.
