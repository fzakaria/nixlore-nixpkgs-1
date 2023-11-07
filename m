From: "duckinator" <duckinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bork: init at 7.0.0
Date: Tue, 07 Nov 2023 18:16:38 +0000
Message-ID: <264473.c1799387931@nixpkgs.nixlore.dev>
In-Reply-To: <264473@nixpkgs.nixlore.dev>
References: <264473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264473#issuecomment-1799387931
X-GitHub-Login: duckinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> though I'd like to see bork 7.0.1 build zipapps without calling it

My understanding is: if it has dependencies, this isn't possible. A zipapp includes the library and all dependencies &mdash; and those dependencies are installed via `pip install --target some_dir dist/yourproject-1.2.3.whl` and then `some_dir` is wrapped up in a ZIP file and a shebang line is slapped at the start.

The pip stage can only be skipped if you're making a zipapp of a project with no dependencies aside from the Python stdlib.
