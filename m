From: "cwp" <cwp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix venv creation in Python environments
Date: Sun, 17 Mar 2024 00:34:32 +0000
Message-ID: <275701.c2002207210@nixpkgs.nixlore.dev>
In-Reply-To: <275701@nixpkgs.nixlore.dev>
References: <275701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275701#issuecomment-2002207210
X-GitHub-Login: cwp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi guys. Sorry for the radio silence, I got COVID and haven't been able to do much coding. 

@3541 Your solution looks like it'd work, but I wonder if we could modify it slightly. Instead of dynamically looking up the location of the wrapper, how bout we just pass that into the call to makeBinaryWrapper? The `--inherit-argv0-path` flag would take an argument much like `--argv0`. Then we don't have to have platform-specific code in the wrapper. What do you think?
