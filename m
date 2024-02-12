From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-ganesha: add tools output for mount.9P helper
Date: Mon, 12 Feb 2024 16:02:54 +0000
Message-ID: <287706.r1875574159@nixpkgs.nixlore.dev>
In-Reply-To: <287706@nixpkgs.nixlore.dev>
References: <287706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287706#pullrequestreview-1875574159
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It seems like a bit of an overkill to have a complete expression for this one script.
I would recommend to make it part of the main expression and use a separate output to install the script. That avoids the code duplication and makes it easier to maintain.

* e,.g. `outputs = [ "out" "tools" ]`
* install the script in `postInstall` into the `$tools` output.
