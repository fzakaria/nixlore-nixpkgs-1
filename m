From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhsenv-bubblewrap: fix fhsenv etc entries
Date: Mon, 04 Mar 2024 08:32:19 +0000
Message-ID: <286360.c1976001675@nixpkgs.nixlore.dev>
In-Reply-To: <286360@nixpkgs.nixlore.dev>
References: <286360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286360#issuecomment-1976001675
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, your comment is a little hard to parse, but I do see one actual issue caused by the current behavior, now that you point it out.

The bind mount essentially dereferences `/proc/self` once and locks it in, making other processes running in the container get the `/proc/$$/mounts` for the wrong PID when they read `/etc/mtab`. That shouldn't matter in most cases, but if you enter yet another layer of user namespaces, *and* that new layer isn't another instance of `buildFHSEnv`, then it starts returning the wrong data.

I'm not at all convinced that this is the cause of the problem you're actually having, but it's a substantive argument for why it should be changed, at least. I'm sorry if it seems like I'm dragging things down here, I just want to make sure we're implementing the *right* fix, rather than just *some* fix, and I still don't understand the problem well enough to know what the right fix is.
